#!/usr/bin/env bash
set -Eeuo pipefail

MAPPER_NAME="nixos-crypt"
REPO_URL="https://git.tyson.land/banana/nixos"
MOUNT_ROOT="/mnt"

die() {
  printf 'ERROR: %s\n' "$*" >&2
  exit 1
}

ask_yes_no() {
  local prompt="$1" answer
  while true; do
    read -r -p "$prompt [y/N]: " answer
    case "${answer,,}" in
      y|yes) return 0 ;;
      n|no|"") return 1 ;;
      *) echo "Please answer y or n." ;;
    esac
  done
}

[[ $EUID -eq 0 ]] || die "Root must be used. Run this script as root."

for cmd in lsblk parted partprobe udevadm cryptsetup btrfs mkfs.btrfs mount umount \
           git nixos-generate-config mkfs.fat mkswap swapon; do
  command -v "$cmd" >/dev/null 2>&1 || die "Required command not found: $cmd"
done

# Resolve the requested system before doing anything destructive.
read -r -p "Install NixOS or Finix? [NixOS/finix] (default: NixOS): " os_choice
case "${os_choice,,}" in
  ""|nixos) ;;
  finix)
    echo "error, finix has not be setup, use nixos."
    exit 1
    ;;
  *) die "Choose NixOS or Finix." ;;
esac

# Connectivity check; open nmtui and check again until connected or cancelled.
while ! curl -fsS --max-time 8 https://example.com/ >/dev/null 2>&1; do
  echo "No internet connection detected."
  command -v nmtui >/dev/null 2>&1 || die "nmtui is not installed."
  nmtui
  ask_yes_no "Check the connection again?" || die "Stopped because internet is unavailable."
done

# Keep disks with mounted filesystems out of the selectable list.
mapfile -t all_disks < <(lsblk -dnpo NAME,TYPE | awk '$2 == "disk" {print $1}')
((${#all_disks[@]} > 0)) || die "No disks detected."

eligible=()
echo
echo "Detected disks (mounted disks are shown but cannot be selected):"
for disk in "${all_disks[@]}"; do
  size=$(lsblk -dnpo SIZE "$disk" | xargs)
  model=$(lsblk -dnpo MODEL "$disk" | xargs)
  [[ -n "$model" ]] || model="(model unavailable)"
  if lsblk -nrpo MOUNTPOINT "$disk" | grep -q '[^[:space:]]'; then
    printf '  %-16s %-8s %s [mounted; excluded]\n' "$disk" "$size" "$model"
  else
    printf '  %-16s %-8s %s\n' "$disk" "$size" "$model"
    eligible+=("$disk")
  fi
done
((${#eligible[@]} > 0)) || die "No unmounted disks are available."

# Largest eligible disk is the default.
default_disk=""
default_bytes=0
for disk in "${eligible[@]}"; do
  bytes=$(lsblk -bdnpo SIZE "$disk" | xargs)
  if (( bytes > default_bytes )); then
    default_bytes=$bytes
    default_disk=$disk
  fi
done

echo
read -r -p "Target disk path [default: $default_disk]: " target_disk
target_disk=${target_disk:-$default_disk}

found=false
for disk in "${eligible[@]}"; do
  [[ "$target_disk" == "$disk" ]] && found=true
done
$found || die "Selected disk is not in the eligible disk list."

echo
echo "WARNING: ALL DATA AND PARTITIONS ON $target_disk WILL BE DESTROYED."
read -r -p "Type exactly '$target_disk' to proceed: " confirmation
[[ "$confirmation" == "$target_disk" ]] || die "Confirmation did not match. Nothing was changed."

# Detect firmware mode from the live environment.
if [[ -d /sys/firmware/efi ]]; then
  firmware="UEFI"
else
  firmware="BIOS"
fi
echo "Detected boot mode: $firmware"

# Partition layout:
# UEFI: 1 GiB EFI System Partition, remainder encrypted root.
# BIOS: 2 MiB BIOS boot partition, encrypted root, 4 GiB swap.
parted -s "$target_disk" mklabel gpt

if [[ "$firmware" == "UEFI" ]]; then
  parted -s "$target_disk" \
    mkpart NIXOS_EFI fat32 1MiB 1025MiB \
    set 1 esp on \
    name 1 NIXOS_EFI \
    mkpart NIXOS_ROOT 1025MiB 100% \
    name 2 NIXOS_ROOT
else
  disk_bytes=$(lsblk -bdnpo SIZE "$target_disk" | xargs)
  (( disk_bytes > 5 * 1024 * 1024 * 1024 )) ||
    die "BIOS layout needs a disk larger than 5 GiB."

  parted -s "$target_disk" -- \
    mkpart BIOS_GRUB 1MiB 3MiB \
    set 1 bios_grub on \
    name 1 BIOS_GRUB \
    mkpart NIXOS_ROOT 3MiB -4GiB \
    name 2 NIXOS_ROOT \
    mkpart NIXOS_SWAP linux-swap -4GiB 100% \
    name 3 NIXOS_SWAP
fi

partprobe "$target_disk"
udevadm settle

part_by_label() {
  local wanted="$1" name label
  while read -r name label; do
    if [[ "$label" == "$wanted" ]]; then
      printf '%s\n' "$name"
      return 0
    fi
  done < <(lsblk -nrpo NAME,PARTLABEL "$target_disk")
  return 1
}

root_part=$(part_by_label NIXOS_ROOT) || die "Could not find the root partition."
if [[ "$firmware" == "UEFI" ]]; then
  efi_part=$(part_by_label NIXOS_EFI) || die "Could not find the EFI partition."
else
  swap_part=$(part_by_label NIXOS_SWAP) || die "Could not find the swap partition."
fi

# Format the EFI and swap partitions where applicable.
if [[ "$firmware" == "UEFI" ]]; then
  mkfs.fat -F 32 -n NIXOS_EFI "$efi_part"
else
  mkswap -L NIXOS_SWAP "$swap_part"
  swapon "$swap_part"
fi

# Create or open the LUKS container. The passphrase is entered interactively.
while true; do
  echo
  echo "Creating LUKS encryption on $root_part. Enter and confirm a passphrase when prompted."
  if cryptsetup luksFormat --type luks2 "$root_part"; then
    if cryptsetup open "$root_part" "$MAPPER_NAME"; then
      break
    fi
  else
    echo "LUKS formatting did not complete."
  fi

  if [[ -e "/dev/mapper/$MAPPER_NAME" ]]; then
    cryptsetup close "$MAPPER_NAME" || true
  fi

  echo
  echo "1) Retry LUKS formatting (this erases the root partition)"
  echo "2) Try unlocking an existing LUKS container"
  echo "3) Abort"
  read -r -p "Choose [1-3]: " retry_choice

  case "$retry_choice" in
    1)
      read -r -p "Type ERASE to confirm reformatting $root_part: " erase_confirm
      [[ "$erase_confirm" == "ERASE" ]] || die "Reformat not confirmed."
      ;;
    2)
      cryptsetup open "$root_part" "$MAPPER_NAME" && break
      echo "Could not unlock it. Check the passphrase and try again."
      ;;
    3) die "Aborted." ;;
    *) echo "Invalid choice." ;;
  esac
done

[[ -b "/dev/mapper/$MAPPER_NAME" ]] || die "Encrypted mapper device did not appear."

# Format the encrypted device as Btrfs and create subvolumes.
# DESTRUCTIVE: this erases any filesystem currently inside the mapper.
mkfs.btrfs -f -L NIXOS_ROOT "/dev/mapper/$MAPPER_NAME"

mkdir -p "$MOUNT_ROOT/.btrfs-top"
mount -t btrfs -o subvolid=5 "/dev/mapper/$MAPPER_NAME" "$MOUNT_ROOT/.btrfs-top"

btrfs subvolume create "$MOUNT_ROOT/.btrfs-top/@root"
btrfs subvolume create "$MOUNT_ROOT/.btrfs-top/@home"
btrfs subvolume create "$MOUNT_ROOT/.btrfs-top/@etc"
btrfs subvolume create "$MOUNT_ROOT/.btrfs-top/@nix"

umount "$MOUNT_ROOT/.btrfs-top"
rmdir "$MOUNT_ROOT/.btrfs-top"

# Mount the root subvolume and its separate subvolumes.
mount -t btrfs -o subvol=@root "/dev/mapper/$MAPPER_NAME" "$MOUNT_ROOT"

mkdir -p "$MOUNT_ROOT/home" "$MOUNT_ROOT/etc" "$MOUNT_ROOT/nix"
mount -t btrfs -o subvol=@home "/dev/mapper/$MAPPER_NAME" "$MOUNT_ROOT/home"
mount -t btrfs -o subvol=@etc  "/dev/mapper/$MAPPER_NAME" "$MOUNT_ROOT/etc"
mount -t btrfs -o subvol=@nix  "/dev/mapper/$MAPPER_NAME" "$MOUNT_ROOT/nix"

if [[ "$firmware" == "UEFI" ]]; then
  mkdir -p "$MOUNT_ROOT/boot/efi"
  mount "$efi_part" "$MOUNT_ROOT/boot/efi"
fi

# Clone the user's configuration repository and seed configuration.nix.
mkdir -p "$MOUNT_ROOT/etc"
cd "$MOUNT_ROOT/etc"
[[ ! -e "$MOUNT_ROOT/etc/nixos" ]] || die "$MOUNT_ROOT/etc/nixos already exists; refusing to overwrite it."
git clone "$REPO_URL" nixos
cd "$MOUNT_ROOT/etc/nixos"
[[ -f .example.configuration.nix ]] || die "Repository is missing example.configuration.nix."
cp .example.configuration.nix configuration.nix

nixos-generate-config --root "$MOUNT_ROOT"

if [[ "$firmware" == "UEFI" ]]; then
  if ask_yes_no "Would you like to edit $MOUNT_ROOT/etc/nixos/configuration.nix now?"; then
    editor="${EDITOR:-}"
    if [[ -z "$editor" ]]; then
      if command -v nano >/dev/null 2>&1; then
        editor="nano"
      elif command -v vi >/dev/null 2>&1; then
        editor="vi"
      else
        echo "No nano or vi found; edit the file manually later."
        editor=""
      fi
    fi
    [[ -z "$editor" ]] || "$editor" "$MOUNT_ROOT/etc/nixos/configuration.nix"
  fi
else
  echo
  echo "BIOS detected: configure $MOUNT_ROOT/etc/nixos/configuration.nix before installing."
  echo "Check the bootloader, encrypted-root settings, and bcachefs root filesystem settings."
fi

echo
echo "Setup complete. Root is mounted at $MOUNT_ROOT."
echo "Review $MOUNT_ROOT/etc/nixos/configuration.nix before running nixos-install."

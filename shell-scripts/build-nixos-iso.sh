#!/usr/bin/env bash
set -Eeuo pipefail

if ! command -v nix-build >/dev/null 2>&1; then
  echo "Error: nix-build was not found." >&2
  exit 1
fi

build_log=$(mktemp)
trap 'rm -f "$build_log"' EXIT

echo "Building the NixOS ISO..."
if ! nix-build '<nixpkgs/nixos>' \
  -A config.system.build.isoImage \
  -I nixos-config=iso.nix 2>&1 | tee "$build_log"; then
  echo "Error: ISO build failed." >&2
  exit 1
fi

# nix-build prints the resulting store path. Use the last such line.
result=$(awk '/^\/nix\/store\// { path = $0 } END { print path }' "$build_log")
if [[ -z "$result" ]]; then
  echo "Error: Could not find the build result path in the build output." >&2
  exit 1
fi

# The build result is usually a directory containing the ISO.
if [[ -f "$result" && "$result" == *.iso ]]; then
  iso="$result"
else
  iso=$(find -L "$result" -type f -name '*.iso' -print -quit 2>/dev/null || true)
fi

if [[ -z "$iso" || ! -f "$iso" ]]; then
  echo "Error: Could not find an ISO file under: $result" >&2
  exit 1
fi

echo
echo "ISO built: $iso"

read -r -p "Run the ISO in a QEMU VM? [y/N] " answer
case "$answer" in
  [Yy]|[Yy][Ee][Ss])
    if ! command -v nix-shell >/dev/null 2>&1; then
      echo "Error: nix-shell was not found." >&2
      exit 1
    fi

    # Quote the ISO path for the shell started by nix-shell.
    printf -v qemu_command \
      'exec qemu-system-x86_64 -m 2048 -cdrom %q -boot d' "$iso"

    nix-shell -p qemu --run "$qemu_command"
    ;;
esac

read -r -p "Copy the ISO to the current directory using doas? [y/N] " answer
case "$answer" in
  [Yy]|[Yy][Ee][Ss])
    destination="$PWD/$(basename "$iso")"
    doas cp -i -- "$iso" "$destination"
    echo "ISO copied to: $destination"
    ;;
esac

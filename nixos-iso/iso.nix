{ pkgs, lib, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>
  ];
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.cinnamon.enable = true;
  services.displayManager.defaultSession = "cinnamon";
  # my pub ssh keys
  users.users.nixos.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOQv77sdYeIbtfALLxbiumReGxlJLB21oCRD5lnrThLj"
  ];
  users.users.root.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOQv77sdYeIbtfALLxbiumReGxlJLB21oCRD5lnrThLj"
  ];
  environment.systemPackages = with pkgs; [
    keyutils
    util-linux
    cryptsetup
    git
    gptfdisk
    parted
    dosfstools
    /* Nixos-setup script */
    (writeShellApplication {
      name = "nixos-setup";
      runtimeInputs = [ git ];
      text = builtins.readFile ./nixos-setup.sh;
    })
    /* bitwarden */
    bitwarden-cli
    bitwarden-desktop
  ];
  nixpkgs.config.allowUnfree = true;
  networking.enableB43Firmware = true; # allows for networking on the X140e
}

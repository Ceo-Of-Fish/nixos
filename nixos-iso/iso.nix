{ pkgs, lib, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>
  ];
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.displayManager.defaultSession = "xfce";
  
  environment.systemPackages = with pkgs; [
    /* bcachefs */
    bcachefs-tools # the bot told me that this isn't allowed.?
    keyutils
    util-linux
    cryptsetup
    gptfdisk
    parted
    dosfstools
    /* Nixos-setup script */
    (writeShellApplication {
      name = "nixos-setup";
      runtimeInputs = [ git ];
      text = builtins.readFile ./nixos-setup.sh;
    })
    /* other stuff */
    bitwarden-cli
  ];
}

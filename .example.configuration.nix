{ config, pkgs, inputs, lib, ... }:
let
  sources = import ./npins;
in

{
/* ----------------------------------Imports------------------------------- */
  imports =
    [
      ./hardware-configuration.nix       # hardware
      "${sources.sops-nix}/modules/sops" # sops
      ./home-manager/home-manager.nix    # home-manager
      ./packages/default.nix             # packages
      ./modules/default.nix              # modules
      ./environment/default.nix          # environment's
      ./bootloader/default.nix           # booloader options
  ];
/* ----------------------------------Imporant stuff------------------------ */

  networking.hostName = "nixos";

  # bios(/dev/sda), uefi, secureBoot
  bootloader = "uefi";

  boot.kernelPackages = pkgs.linuxPackages_latest;

  modules.commons.enable = true;

/* ----------------------------------NixPath------------------------------- */

  nix.nixPath = [
    "nixpkgs=${sources.nixpkgs}"
    "nixos-config=/etc/nixos/configuration.nix"
  ];
  nix.settings.nix-path = config.nix.nixPath;

/* ----------------------------------SopsNix------------------------------- */

  sops = {
    defaultSopsFile = ./secrets.yaml;
    age.keyFile = "/home/banana/.config/sops/age/keys.txt";
  };

/* ----------------------------------Packages------------------------------ */

  packages.art.enable = true;
  packages.cli.enable = true;
  packages.extars.enable = true;
  packages.gaming.enable = true;
  packages.gui.enable = true;
  packages.helium.enable = true;
  packages.scripts.enable = true;

/* ----------------------------------Enviroment---------------------------- */

  environment.cinnamon.enable = false;
  environment.hyprland.enable = false;
  environment.twin.enable = false;
  environment.dwm.enable = false;
  environment.openbox.enable = true;

/* ----------------------------------Modules------------------------------- */

  modules.access-control.enable = true;
  modules.users.enable = true;
  modules.ai.enable = true;
  modules.searxng.enable = true;
  modules.flatpak.enable = true;
  modules.syncthing.enable = true;
# Shells
  modules.fish.enable = true;
  # modules.nushell.enable = true;

/* ----------------------------------Other--------------------------------- */

                 ## Allows GTK2 packages to be used ##
  nixpkgs.config.problems.handlers = {
    "gtk+".broken = "warn";
  };

  networking.enableB43Firmware = true; # reqired for the thinkpad X140e to connect to wifi, however harmless to keep enable.

}

{ config, pkgs, inputs, ... }:
let
  sources = import ./npins;
in
{
/* ----------------------------KERNAL---------------------------- */

  boot.kernelPackages = pkgs.linuxPackages_latest;  # lastest stable
# boot.kernelPackages = pkgs.linuxPackages_testing; # mainline
        ## Note if one isn't choosen, LTS will be chosen ##  

/* ----------------------------HOSTNAME-------------------------- */

  networking.hostName = "nixos"; 

/* ----------------------------IMPORTS--------------------------- */

  imports =
    [ 

/* ----------------------------REQIRED--------------------------- */

      ./hardware-configuration.nix  # Duh we need hardware
      ./addons/home-manager.nix     # Npins is used here

/* ----------------------------PKGS------------------------------ */

      ./pkg/art.nix    # Art programs.
      ./pkg/cli.nix    # Mostly CLI programs.
      ./pkg/extars.nix # Anything that doesn't fit in normal ones.
      ./pkg/gaming.nix # steam, lutris, etc
      ./pkg/gui.nix    # gui apps like stremio.

/* ----------------------------SERVICES-------------------------- */

                 ## Note There Are A Lot Of These ##
#     ./addons/twin.nix
      ./addons/commons.nix
      ./addons/access-control.nix
      ./addons/ai.nix
      ./addons/search-engines.nix
#     ./addons/openbox.nix
      ./addons/cinnamon.nix
      ./addons/users.nix
      ./addons/fish.nix

/* ----------------------------Boot-Loader----------------------- */

      ./boot/uefi-secureboot.nix # uefi w/ secureboot
#     ./boot/uefi-boot.nix       # uefi
#     ./boot/bios-boot.nix       # bios (must set boot drive)
  ];

/* ----------------------------NIXOS PACKAGES OPTIONS------------ */

  nix.nixPath = [
    "nixpkgs=${sources.nixpkgs}"
    "nixos-config=/etc/nixos/configuration.nix"
  ];
  nix.settings.nix-path = config.nix.nixPath;
  nix.channel.enable = false;

/* ----------------------------ANYTHING ELSE--------------------- */

                 ## Allows GTK2 packages to be used ##
  nixpkgs.config.problems.handlers = {
    "gtk+".broken = "warn";
  };
}

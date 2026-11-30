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

/* ----------------------------HARDWARE-------------------------- */

      ./hardware-configuration.nix  # Duh we need hardware
      "${sources.sops-nix}/modules/sops" # sops.nix
/* ----------------------------PKGS------------------------------ */

      ./pkg/art.nix             # Art programs.
      ./pkg/cli.nix             # Mostly CLI programs.
      ./pkg/extars.nix          # Anything that doesn't fit in normal ones.
      ./pkg/gaming.nix          # steam, lutris, etc
      ./pkg/gui.nix             # gui apps like stremio.
      ./pkg/syncthing.nix       # syncthing
      ./pkg/helium.nix          # helium pkg

/* ----------------------------SERVICES-------------------------- */

                 ## Note There Are A Lot Of These ##
      ./addons/access-control.nix # Doas
      ./addons/commons.nix        # All the shared items
      ./addons/ai.nix             #
      ./addons/search-engines.nix # searxng
      ./addons/users.nix          #
      ./addons/home-manager.nix

/* ----------------------------DE/TUI/WM------------------------- */

      ./addons/cinnamon.nix
      ./pkg/twin.nix # https://github.com/cosmos72/twin

/* ----------------------------SHELLS---------------------------- */

#     ./addons/nu.nix
      ./addons/fish.nix
#     ./addons/zsh.nix 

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

/* ----------------------------SOPS NIX-------------------------- */

  sops = {
    defaultSopsFile = ./secrets.yaml;
    age.keyFile = "/home/banana/.config/sops/age/keys.txt";
  };


/* ----------------------------ANYTHING ELSE--------------------- */

                 ## Allows GTK2 packages to be used ##
  nixpkgs.config.problems.handlers = {
    "gtk+".broken = "warn";
  };

  networking.enableB43Firmware = true; # reqired for the thinkpad X140e to connect to wifi, however harmless to keep enable.
}

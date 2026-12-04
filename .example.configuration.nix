{ config, pkgs, inputs, ... }:
let
  sources = import ./npins;
in
{
  boot.kernelPackages = pkgs.linuxPackages_latest;  # lastest stable
# boot.kernelPackages = pkgs.linuxPackages_testing; # mainline
        ## Note if one isn't choosen, LTS will be chosen ##  

/* ----------------------------------HostName------------------------------ */

  networking.hostName = "nixos"; 

/* ----------------------------------Imports------------------------------- */

  imports =
    [ 

/* ----------------------------------Hardware------------------------------ */

      ./hardware-configuration.nix  # Duh we need hardware
      "${sources.sops-nix}/modules/sops" # sops.nix

/* ----------------------------------HomeManager--------------------------- */

      ./home-manager/home-manager.nix

/* ----------------------------------Packages------------------------------ */

      ./packages/art.nix     # Art programs.
      ./packages/cli.nix     # Mostly CLI programs.
      ./packages/extars.nix  # Anything that doesn't fit in normal ones.
      ./packages/gaming.nix  # steam, lutris, etc
      ./packages/gui.nix     # gui apps like stremio.
      ./packages/helium.nix  # helium pkg
      ./packages/scripts.nix # Contains and packages scripts

/* ----------------------------------Modules------------------------------- */

                 ## Note There Are A Lot Of These ##
      ./modules/syncthing.nix         # syncthing
      ./modules/access-control.nix # Doas
      ./modules/commons.nix        # All the shared items
      ./modules/ai.nix             #
      ./modules/searxng.nix        #
      ./modules/users.nix          #

                ## ./addons should never be added ##

/* ----------------------------------DE's/WM's----------------------------- */

      ./evirments/cinnamon.nix
      ./evirments/twin.nix # https://github.com/cosmos72/twin

/* ----------------------------------Shells-------------------------------- */

  ## The default shell is set in the ./modules/users.nix file! ##
#     ./modules/nu.nix
      ./modules/fish.nix
#     ./modules/zsh.nix 

/* ----------------------------------BootLoaders--------------------------- */

#     ./bootloader/uefi-secureboot.nix # uefi w/ secureboot
      ./bootloader/uefi-boot.nix       # uefi
#     ./bootloader/bios-boot.nix       # bios (must set boot drive)
  ];

/* ----------------------------------Packages------------------------------ */

  nix.nixPath = [
    "nixpkgs=${sources.nixpkgs}"
    "nixos-config=/etc/nixos/configuration.nix"
  ];
  nix.settings.nix-path = config.nix.nixPath;
  nix.channel.enable = false;

/* ----------------------------------SopsNix------------------------------- */

  sops = {
    defaultSopsFile = ./secrets.yaml;
    age.keyFile = "/home/banana/.config/sops/age/keys.txt";
  };


/* ----------------------------------Other--------------------------------- */

                 ## Allows GTK2 packages to be used ##
  nixpkgs.config.problems.handlers = {
    "gtk+".broken = "warn";
  };

  networking.enableB43Firmware = true; # reqired for the thinkpad X140e to connect to wifi, however harmless to keep enable.
}

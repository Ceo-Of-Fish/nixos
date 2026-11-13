{ pkgs, ... }:

let
  sources = import ../npins;
in
{
  imports = [
    (sources.home-manager + "/nixos")
  ];

  home-manager = {                                    #
    useGlobalPkgs = true;                             #
    useUserPackages = true;                           #
  extraSpecialArgs = {                                #
    inherit sources;                                  #
    inputs = sources;                                 # I am unsure as I just imporated this from my flake
    };                                                # 
    users.banana = ../home-manager/cinnamon.home.nix; # My config file.
    backupFileExtension = "hmbackup";                 # Inside the config, home-manager will auto remove old backups.
  };
}

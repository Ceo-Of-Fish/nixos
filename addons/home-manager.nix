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
    users.banana = ../home-manager/banana.home.nix;   # Banana config file.
    users.root = ../home-manager/root.home.nix;       # Root config file.
    backupFileExtension = "hmbackup";                 # Inside the config, home-manager will auto remove old backups.
  };
}

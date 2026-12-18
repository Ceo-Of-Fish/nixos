{ lib, ... }:

{
  imports = [
    ./access-control.nix #
#    ./nushell.nix    
    ./users.nix #
    ./ai.nix     #         
    ./fish.nix    # 
    ./searxng.nix  #  
    ./commons.nix     #    
    ./flatpak.nix  #
    ./syncthing.nix #
  ];
}

{ pkgs, ... }:

let
  sources = import ./.tack;
in
{
  imports = [
    (sources.home-manager + "/nixos")
  ];

  home-manager = {                                    
    useGlobalPkgs = true;                             
    useUserPackages = true;                           

    extraSpecialArgs = {                                
      inherit sources;                                  
      inputs = sources;                                 
    };                                                   

    users.banana = ./banana.home;   
    backupFileExtension = "hmbackup";                 
  };
}

{ pkgs, ... }:

let
  sources = import ../npins;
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
    users.root = ./root.home;       
    backupFileExtension = "hmbackup";                 
  };
}

{ lib, ... }:

{
  imports = [ 
    ./art.nix #
    ./cli.nix
    ./extars.nix  
    ./gui.nix     
    ./gaming.nix  
    ./helium.nix  
    ./scripts.nix
  ];
  options.packages.enable =
    lib.mkEnableOption "my packages";
 /*
  config = lib.mkIf config.profiles.desktop.enable {
    packages.art.enable = true;
    packages.cli.enable = true;
    packages.extars.enable = true;
    packages.gaming.enable = true;
    packages.gui.enable = true;
    packages.helium.enable = true;
    packages.scripts.enable = true;
  }; */
}

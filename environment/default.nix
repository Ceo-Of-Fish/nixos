{ lib, ... }:

{
  imports = [
    ./cinnamon.nix
    ./twin.nix
  ];
  options.environment.enable =
    lib.mkEnableOption "yus";
}

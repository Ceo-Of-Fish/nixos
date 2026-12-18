{ lib, config, ... }:

{
  imports = [
    ./cinnamon.nix
    ./twin.nix
  ];
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
}

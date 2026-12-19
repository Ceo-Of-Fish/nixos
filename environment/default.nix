{ lib, config, ... }:

{
  imports = [
    ./cinnamon.nix
    ./twin.nix
    ./hyprland.nix
    ./dwm.nix
    ./openbox.nix
  ];
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
}

{ lib, config, ... }:

{
  imports = [
    ./cinnamon.nix
    ./twin.nix
    ./hyprland.nix
    ./dwm.nix
    ./openbox.nix
  ];
  services.xserver = {
    enable = true;
    displayManager = { 
      startx.enable = true;
      startx.generateScript = true;
    };
    libinput.touchpad.tapping = false;
  };
}

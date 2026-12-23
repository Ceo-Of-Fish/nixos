{ pkgs, config, lib, ... }:
{
  options.environment.openbox.enable =
    lib.mkEnableOption "openbox";
  config = lib.mkIf config.environment.openbox.enable {
    services.xserver = {
      windowManager.openbox.enable = true;
      exportConfiguration = true;
    };
    services.libinput.touchpad.naturalScrolling = true;
    # home manager stuff
    home-manager.users.banana.imports = [ ./.config/tint2.home ./.config/openbox.home ];
    environment.systemPackages = with pkgs; [
      rofi # app search
      nemo-with-extensions # file manager
      file-roller # archive manager
      xed-editor # text editor
      gnome-disk-utility # disk management
      gnome-terminal
      udisks
   /* tilt2 is managed in the .home files */
      gnome-calculator
      xinit
      blueman
      nemo
    ];
  };
}

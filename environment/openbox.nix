{ pkgs, config, lib, ... }:
{
  options.environment.openbox.enable =
    lib.mkEnableOption "openbox";
  config = lib.mkIf config.environment.openbox.enable {
    services.xserver.windowManager.openbox.enable = true;
    # home manager stuff
    home-manager.users.banana.imports = [ ./.config/tint2.home ./.config/openbox.home ];
    environment.systemPackages = with pkgs; [
      rofi # app search
      thunar # file manager
   /* tilt2 is managed in the .home files */
    ];
  };
}

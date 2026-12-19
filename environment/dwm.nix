{ pkgs, config, lib, ... }:
{
  options.environment.dwm.enable =
    lib.mkEnableOption "DWM";
  config = lib.mkIf config.environment.dwm.enable {
    services.xserver.windowManager.dwm.enable = true;
    home-manager.users.banana.imports = [ /* ./.config/dwm.home */ ./.config/waybar.home ];
  };
}

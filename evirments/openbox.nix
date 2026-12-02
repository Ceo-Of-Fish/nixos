/*
## Todo: 
- tint2 or polybar for taskbar
- jgmenu for app menu
- feh for wallpapers
- dunst for noficaiton
- xfce4-power-manager for power options
- flameshot for screenshot and clipborad management
*/
{ config, ... }:
{
  services.xserver.windowManager.openbox.enable = true;

  home-manager.users.banana.imports = [ ./.config/openbox.home ];
}

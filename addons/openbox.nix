#WIP
{ config, pkgs, ... }:
{
#  services.xserver.enable = true;
#  services.xserver.displayManager.lightdm.enable = true; # currently using cinnamon
  services.xserver.windowManager.openbox.enable = true;
  programs.thunar.enable = true;
  programs.xfconf.enable = true;

  services.gvfs.enable = true;
  services.tumbler.enable = true;

  environment.systemPackages = with pkgs; [
    tint2
    rofi
    picom
    dunst
    feh
    pavucontrol
    networkmanagerapplet
    blueman
    obconf
  ];
}

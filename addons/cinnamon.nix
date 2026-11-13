{ pkgs, config, ... }:
{
  # if you can't guess what this is I'm gonna cry and die.
  services.xserver.desktopManager.cinnamon.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.enable = true;
  programs.ssh.enableAskPassword = false; # disables the gui git push as it kinda sucks ass
}

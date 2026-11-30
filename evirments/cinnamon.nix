{ pkgs, config, ... }:
{
  imports = [ ../addons/lightdm.nix ];
  services.xserver.desktopManager.cinnamon.enable = true;
  programs.ssh.enableAskPassword = false; # disables the gui git push as it kinda sucks ass
  
  home-manager.users.banana.imports = [
    ./.config/cinnamon.home
  ];
}

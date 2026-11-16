{ config, inputs, pkgs, lib, firefox-addons, ... }:
{
  home.username = "root";
  home.homeDirectory = "/root";
  home.overwriteBackup = true;
  programs.git = {
    settings.root = {
      name  = "aiden";
      email = "aiden@tysona.cv";
    };
  };
  home.stateVersion = "26.11"; # has to be here but doesn't really matter.
  programs.home-manager.enable = true;
}


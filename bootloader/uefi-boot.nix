{ config, pkgs, ... }:
{ 
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.limine = {
    enable = true;
    maxGenerations = 15;
    secureBoot.enable = false; # follow the readme to install secureboot
    efiInstallAsRemovable = true;
  };
  environment.systemPackages = with pkgs; [
    pkgs.sbctl
  ];
}

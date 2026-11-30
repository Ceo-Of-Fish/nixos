{ config, pkgs, ... }:
{ 
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.limine = {
    enable = true;
    maxGenerations = 15;
    secureBoot.enable = true;
    efiInstallAsRemovable = true; # Some devices may need this to boot correctly, note this will not work on bios machines
  };
  environment.systemPackages = with pkgs; [
    pkgs.sbctl
  ];
}

{ config, lib, pkgs, ... }:

let
  selected = config.modules.bootloader;
in
{
  options.modules.bootloader = lib.mkOption {
    type = lib.types.enum [ "bios" "uefi" "secureBoot" ];
    default = "uefi";
    description = "Bootloader configuration to use.";
  };

  config = lib.mkMerge [
    (lib.mkIf (selected == "bios") {
      boot.loader.limine = {
        enable = true;
        biosDevice = "/dev/sda";
        maxGenerations = 15;
      };
    })

    (lib.mkIf (selected == "uefi") {
      boot.loader.efi.canTouchEfiVariables = true;
      boot.loader.limine = {
        enable = true;
        maxGenerations = 15;
        secureBoot.enable = false;
        efiInstallAsRemovable = true;
      };
      environment.systemPackages = with pkgs; [
        pkgs.sbctl
      ];
    })

    (lib.mkIf (selected == "secureBoot") {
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
    })
  ];
}

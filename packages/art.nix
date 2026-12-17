{ pkgs, config, lib, packages, ... }:
{
  options.packages.art.enable =
    lib.mkEnableOption "Art Programs";

  config = lib.mkIf config.packages.art.enable {
    environment.systemPackages = with pkgs; [
      kdePackages.kdenlive
      krita
      gimp
      inkscape
    ];
  };
}

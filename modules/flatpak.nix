{ pkgs, lib, config, ... }:
let
  sources = builtins.import ../npins;
in
{
  imports = [
    (sources.nix-flatpak + "/modules/nixos.nix")
  ];
  options.modules.flatpak.enable = lib.mkEnableOption "flatpaks";

  config = lib.mkIf config.modules.flatpak.enable {
    services.flatpak = {
      enable = true;
      packages = [
        "org.vinegarhq.Sober"
      ];
    };
    xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ]; # needed for openbox
    };
  };
}

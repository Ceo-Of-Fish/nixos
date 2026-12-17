{ pkgs, config, ... }:
let
  sources = import ../npins;
in
{
  imports = [
    "${sources.nix-flatpak}/modules/nixos.nix"
  ];
  services.flatpak = {
    enable = true;
    packages = [
      "org.vinegarhq.Sober"
    ];
  };
}

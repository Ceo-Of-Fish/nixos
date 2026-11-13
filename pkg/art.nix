{ pkgs, config, ... }:
{
  environment.systemPackages = with pkgs; [
    kdePackages.kdenlive
    krita
    gimp
    inkscape
  ];
}

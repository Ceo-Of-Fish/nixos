{ pkgs, config, ... }:
{
  environment.systemPackages = [
#    pkgs.nextcloud-talk-desktop
#    pkgs.nextcloud-client
    pkgs.orca-slicer
    pkgs.hyfetch
    pkgs.godot_4
    pkgs.mullvad-browser
    pkgs.ladybird
    pkgs.ratty
    pkgs.vesktop
    pkgs.thunderbird
    pkgs.video-downloader
    pkgs.obsidian
    pkgs.localsend
    pkgs.libreoffice
    pkgs.vscodium
    pkgs.winetricks
    pkgs.snapshot
    pkgs.lutris
    pkgs.tutanota-desktop
    pkgs.stremio-linux-shell
    pkgs.bitwarden-desktop 
  ];
  services.mullvad-vpn.gui.enable = true;
}

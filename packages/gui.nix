{ pkgs, config, lib, ... }:
{
  options.packages.gui.enable =
    lib.mkEnableOption "Gui Apps";
  config = lib.mkIf config.packages.gui.enable {
    environment.systemPackages = [
  #    pkgs.nextcloud-talk-desktop
  #    pkgs.nextcloud-client
      pkgs.orca-slicer
      pkgs.hyfetch
      pkgs.godot_4
      pkgs.mullvad-browser
      pkgs.ladybird
      pkgs.video-downloader # reqires the yt-dlp in pkg/cli
      pkgs.obsidian
      pkgs.localsend
      pkgs.libreoffice
      pkgs.vscodium
      pkgs.vscode-extensions.jnoortheen.nix-ide
      pkgs.winetricks
      pkgs.snapshot
      pkgs.lutris
      pkgs.tutanota-desktop
      pkgs.stremio-linux-shell
      pkgs.bitwarden-desktop 
      (pkgs.discord.override {
        withOpenASAR = true;
        withVencord = true; # complementary
      })
    ];
    services.mullvad-vpn.gui.enable = true;
  };
}

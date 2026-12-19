{ pkgs, config, lib, ... }:
let
  sources = import ../npins;
  hytale = pkgs.callPackage (sources.hytale-launcher-nix + "/package.nix") { };
in
{
  options.packages.gaming.enable =
    lib.mkEnableOption "gaming";
  config = lib.mkIf config.packages.gaming.enable {
    environment.systemPackages = with pkgs; [
       prismlauncher 
       lutris
       hytale.hytale-launcher# hytale
       daggerfall-unity # daggerfall unity verison
    ];
    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
      dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
      localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
      gamescopeSession.steamArgs = [
        "--ozone-platform=wayland"
        "--enable-features=UseOzonePlatform"
      ];
    };
    # Obs
    programs.obs-studio = {
      enable = true;
      enableVirtualCamera = false;
/*      # optional Nvidia hardware acceleration
      package = (
        pkgs.obs-studio.override {
          cudaSupport = true;
        }
      );
*/
     plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-backgroundremoval
        obs-pipewire-audio-capture
        obs-vaapi #optional AMD hardware acceleration
        obs-gstreamer
        obs-vkcapture
     ];
    };
  };
}

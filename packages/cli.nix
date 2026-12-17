{ pkgs, config, lib, ... }:
{
  options.packages.cli.enable =
    lib.mkEnableOption "Cli Apps";
  config = lib.mkIf config.packages.cli.enable {
    environment.systemPackages = with pkgs; [
      bitwarden-cli
      yt-dlp
      android-tools
      gh # github cli
      gnupg
      pinentry-tty
      btop
      git
      tree
      nom
      wine
      npins
    ];
    services.mullvad-vpn.enable = true; # for the gui app, check gui section.
  };
}

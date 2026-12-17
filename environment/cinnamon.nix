{ pkgs, config, lib, ... }:
{
  options.environment.cinnamon.enable =
    lib.mkEnableOption "Cinnamon DE";
  config = lib.mkIf config.environment.cinnamon.enable {
    services.xserver.desktopManager.cinnamon.enable = true;
    programs.ssh.enableAskPassword = false; # disables the gui git push as it kinda sucks ass
    # dconf setup
    home-manager.users.banana.imports = [ ./.config/cinnamon.home ];
  };
}

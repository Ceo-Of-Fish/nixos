{ pkgs, config, lib, ... }:
{
  options.environment.hyprland.enable =
    lib.mkEnableOption "Hyprland WM";
  config = lib.mkIf config.environment.hyprland.enable {
      programs.hyprland = {
        enable = true;
        withUWSM = true; # recommended for most users
        xwayland.enable = true; # Xwayland can be disabled.
    };
    environment.systemPackages = with pkgs; [
      hyprlauncher
    ];
    # home manager stuff
    home-manager.users.banana.imports = [ ./.config/hyprland.home ./.config/waybar.home ];
  };
}

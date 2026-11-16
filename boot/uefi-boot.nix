{ config, pkgs, ... }:
{ 
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.limine = {
    enable = true;
    maxGenerations = 15;
    secureBoot.enable = false; # follow the readme to install secureboot
    efiInstallAsRemovable = true; # Some devices may need this to boot correctly, note this will not work on bios machines
    # custimizing the boot loader
    style = {
      # Wallpaper: absolute path(s); if multiple, one is selected randomly
      wallpapers = [ "/etc/nixos/boot/wallpapers/23970561.png" "/etc/nixos/boot/wallpapers/23970578.jpg" ];
      wallpaperStyle = "centered"; # "centered", "stretched", or "tiled"
      backdrop = "49aee0";          # fill color for centered wallpaper, RRGGBB

      interface = {
        branding = "NixOS (Uefi)";       # title at top
        brandingColor = "00AAAA";    # RRGGBB
        helpColor = "00AA00";        # RRGGBB
        helpColorBright = "55FF55";  # RRGGBB
        helpHidden = false;          # hide keybind hints
#        resolution = "1920x1080";    # Limine menu resolution
      };

      graphicalTerminal = {
        background = "00000000";     # TTRRGGBB; TT is transparency
        foreground = "FFFFFF";      # RRGGBB
        brightBackground = "555555";
        brightForeground = "FFFFFF";
        palette = "000000;AA0000;00AA00;AA5500;0000AA;AA00AA;00AAAA;AAAAAA";
        brightPalette = "555555;FF5555;55FF55;FFFF55;5555FF;FF55FF;55FFFF;FFFFFF";

        font = {
          scale = "1x1";              # width x height
          spacing = 0;                # horizontal spacing in pixels
        };

        margin = 0;                   # terminal margin
        marginGradient = 0;           # margin gradient thickness
      };
    };
  };
  environment.systemPackages = with pkgs; [
    pkgs.sbctl
  ];
}

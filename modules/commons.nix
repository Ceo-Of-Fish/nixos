# These are the common items that every config uses so its easier to have it here, yes it is a mess, no I don't care
{ config, pkgs, lib, ... }:
{
  options.modules.commons.enable =
    lib.mkEnableOption "commons";

  config = lib.mkIf config.modules.commons.enable {

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    #fonts
    fonts.packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      liberation_ttf
      fira-code
      fira-code-symbols
      mplus-outline-fonts.githubRelease
      dina-font
      proggyfonts
    ];

    programs.nh = {
      enable = true;
  #    clean.enable = true;
  #    clean.extraArgs = "--keep-since 4d --keep 3";
  #    flake = "/home/user/my-nixos-config"; # sets NH_OS_FLAKE variable for you
    };

    nix.channel.enable = false; 
    networking.networkmanager.enable = true;
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          # lets you see the battery % on supported devices.
          Experimental = true;
          # Allows faster connection at the cost of more batter useage.
          FastConnectable = true;
        };
        Policy = {
          # Enable all controllers when they are found. This includes
          # adapters present on start as well as adapters that are plugged
          # in later on. Defaults to 'true'.
          AutoEnable = true;
        };
      };
    };
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };



  # Defaults I am dammed not to list cuz they are super oboulus
    time.timeZone = "America/New_York";

    i18n.defaultLocale = "en_US.UTF-8";

    i18n.extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

    # garbage collecting
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
    system = {
      stateVersion = "26.11"; # reqired and will send a warning when changed.
    };
    zramSwap = {
      enable = true;
      algorithm = "zstd";
      memoryPercent = 25;
      priority = 100; # The linux kernel will try to use this when possible
    };
    swapDevices = [{
      device = "/var/lib/swapfile";
      size = 512; # 512MB swap file, used just in case ram becomes full
      priority = 10; # means the kernel won't use unless nessary
    }];
    nixpkgs.config.allowUnfree = true;
    services.printing.enable = true;
  };
}

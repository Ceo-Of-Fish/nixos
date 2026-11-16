{ config, inputs, pkgs, ... }:
{


  programs.firefox = {
    enable = true;
  
    languagePacks = [ "en-US" ];
  
    profiles.banana = {
      settings = {
        # Removes unwanted ads and bloat
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.newtabpage.activity-stream.showSponsoredStories" = false;
        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.newtabpage.activity-stream.feeds.section.topstories.options" = false;
    
        # Increases security
        "browser.contentblocking.category" = "strict";
        "privacy.trackingprotection.enabled" = true;
        "privacy.trackingprotection.socialtracking.enabled" = true;
        "privacy.trackingprotection.cryptomining.enabled" = true;
        "privacy.trackingprotection.fingerprinting.enabled" = true;
        "privacy.resistFingerprinting" = true;

        # custom settings that benfits me
        "browser.ml.chat.hideLocalhost" = false; # allows the use of Open WebUI in the firefox side pannel
        "identity.fxaccounts.enabled" = false; # disables all options for firefox sync
        # Home page options
        "browser.startup.homepage" = "http://hister.tysona.cv/";
        "browser.newtabpage.activity-stream.newtabWallpapers.user.enabled" = true;
        "browser.newtabpage.activity-stream.newtabWallpapers.user.enabled.migrated" = false;
        "browser.newtabpage.activity-stream.newtabWallpapers.wallpaper" = "firefox-b";
        "services.settings.main.newtab-wallpapers-v2.last_check" = "1791464844";
        "browser.newtabpage.activity-stream.hideLogo" = true;
      };

      containers = {
        Google = {
          color = "red";
          icon = "fingerprint";
          id = 2;
        };
        ceo-of-fish = {
          color = "blue";
          icon = "circle";
          id = 1;
        };
      };

      search = {
        engines = {
          searx = {
            name = "SearXNG";
            urls = [
              {
                template = "http://127.0.0.1:8888/search?q={searchTerms}";
              }
            ];
            iconMapObj."16" =
              "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/searxng.svg";
            definedAliases = [ "@searx" ];
          };
          hister = {
            name = "Hister";
            urls = [
              {
                template = "http://hister.tysona.cv/?q={searchTerms}"; # I run it through netbird on a VPS
              }
            ];
            iconMapObj."16" =
              "https://hister.org/logo.png";
            definedAliases = [ "@hister" ];
          };
        };
      
        default = "searx";
        order = [ "searx" "hister" "ddg" ];
      };
      
      extensions.packages =
        with inputs.firefox-addons.packages.${pkgs.system};
        [
          ublock-origin
          bitwarden
        ];
    };
  
    policies = {
      DisableTelemetry = true;
    };
  };
  xdg.desktopEntries.openwebui = {
    name = "Open WebUI";
    exec = "firefox --app=http://172.0.0.1:8080";
  };

  home.username = "banana";
  home.homeDirectory = "/home/banana";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.11"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [
    inputs.hytale-launcher.packages.${pkgs.system}.default
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/banana/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  dconf.settings = {
    "org/cinnamon/desktop/background" = {
      "picture-uri" = "file:///etc/nixos/home-manager/assets/drawing.svg";
      "picture-options" = "zoom";
      "color-shading-type" = "solid";
      "primary-color" = "#000000";
      "secondary-color" = "#000000";
    };
    "org/cinnamon/desktop/interface" = {
      gtk-theme = "Mint-Y-Dark-Blue";
      icon-theme = "Mint-Y-Blue";
      color-scheme = "prefer-dark";
    };

    "org/cinnamon/desktop/wm/preferences" = {
      theme = "Mint-Y-Dark-Blue";
    };

    "org/cinnamon/theme" = {
      name = "Mint-Y-Dark-Blue";
    };
  };



  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}


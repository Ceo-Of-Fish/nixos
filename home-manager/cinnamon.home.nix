{ config, inputs, pkgs, lib, firefox-addons, ... }:
{
  home.username = "banana";
  home.homeDirectory = "/home/banana";
  home.overwriteBackup = true;
  programs.firefox = {
    enable = true;
  
    languagePacks = [ "en-US" ];
  
    profiles.banana = {
      settings = {
        "browser.startup.homepage" = "https://hister.(my website)/";
        
       # Removes unwanted ads and bloat
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.newtabpage.activity-stream.showSponsoredStories" = false;
        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.newtabpage.activity-stream.feeds.section.topstories.options" = false;
        "browser.nova.enabled" = false; # disables the ugly nova theme
    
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
        # Wallpaper options
        "browser.newtabpage.activity-stream.newtabWallpapers.user.enabled" = true;
        "browser.newtabpage.activity-stream.newtabWallpapers.user.enabled.migrated" = false;
        "browser.newtabpage.activity-stream.newtabWallpapers.wallpaper" = "firefox-b";
        "services.settings.main.newtab-wallpapers-v2.last_check" = "1791464844";
        # options taken directly from betterfox:
        "gfx.content.skia-font-cache-size" = 20;
        "content.notify.interval" = 100000;
        "gfx.canvas.accelerated.cache-size" = 512;
        "media.cache_readahead_limit" = 3600;
        "media.cache_resume_threshold" = 1800;
        "image.mem.decode_bytes_at_a_time" = 32768;
        "network.buffer.cache.size" = 65535;
        "network.buffer.cache.count" = 48;
        "network.http.max-connections" = 1800;
        "network.http.max-persistent-connections-per-server" = 10;
        "network.http.max-urgent-start-excessive-connections-per-host" = 5;
        "network.http.request.max-start-delay" = 5;
        "network.dnsCacheExpiration" = 3600;
#        "browser.contentblocking.category" = "strict";
        "browser.download.start_downloads_in_tmp_dir" = true;
        "browser.uitour.enabled" = false;
        "privacy.globalprivacycontrol.enabled" = true;

        /** OCSP & CERTS / HPKP ***/
        "security.OCSP.enabled" = 0;
        "privacy.antitracking.isolateContentScriptResources" = true;
        "security.csp.reporting.enabled" = false;

        /** SSL / TLS ***/
        "security.ssl.treat_unsafe_negotiation_as_broken" = true;
        "browser.xul.error_pages.expert_bad_cert" = true;
        "security.tls.enable_0rtt_data" = false;

        /** DISK AVOIDANCE ***/
        "browser.cache.disk.enable" = false;
        "browser.privatebrowsing.forceMediaMemoryCache" = true;
        "media.memory_cache_max_size" = 65536;
        "browser.sessionstore.interval" = 60000;

        /** SHUTDOWN & SANITIZING ***/
        "privacy.history.custom" = true;

        /** SPECULATIVE LOADING ***/
        "network.http.speculative-parallel-limit" = 0;
        "network.dns.disablePrefetch" = true;
        "network.dns.disablePrefetchFromHTTPS" = true;
        "browser.urlbar.speculativeConnect.enabled" = false;
        "browser.places.speculativeConnect.enabled" = false;
        "network.prefetch-next" = false;

        /** SEARCH / URL BAR ***/
        "browser.urlbar.trimHttps" = true;
        "browser.urlbar.untrimOnUserInteraction.featureGate" = true;
        "browser.search.separatePrivateDefault.ui.enabled" = true;
        "browser.search.suggest.enabled" = false;
        "browser.urlbar.quicksuggest.enabled" = false;
        "browser.urlbar.groupLabels.enabled" = false;
        "browser.formfill.enable" = false;
        "network.IDN_show_punycode" = true;

        /** HTTPS-ONLY MODE ***/
        "dom.security.https_only_mode" = true;
        "dom.security.https_only_mode_error_page_user_suggestions" = true;

        /** PASSWORDS ***/
        "signon.formlessCapture.enabled" = false;
        "signon.privateBrowsingCapture.enabled" = false;
        "network.auth.subresource-http-auth-allow" = 1;
        "editor.truncate_user_pastes" = false;

        /** EXTENSIONS ***/
        "extensions.enabledScopes" = 5;

        /** HEADERS / REFERERS ***/
        "network.http.referer.XOriginTrimmingPolicy" = 2;

        /** VARIOUS ***/
        "pdfjs.enableScripting" = false;

        /** SAFE BROWSING ***/
        "browser.safebrowsing.downloads.remote.enabled" = false;

        /** MOZILLA ***/
        "permissions.default.desktop-notification" = 2;
        "permissions.default.geo" = 2;
        "geo.provider.network.url" = "https://beacondb.net/v1/geolocate";
        "browser.search.update" = false;
        "permissions.manager.defaultsUrl" = "";
        "extensions.getAddons.cache.enabled" = false;

        /** TELEMETRY ***/
        "datareporting.policy.dataSubmissionEnabled" = false;
        "datareporting.healthreport.uploadEnabled" = false;
        "toolkit.telemetry.unified" = false;
        "toolkit.telemetry.enabled" = false;
        "toolkit.telemetry.server" = "data: =";
        "toolkit.telemetry.archive.enabled" = false;
        "toolkit.telemetry.newProfilePing.enabled" = false;
        "toolkit.telemetry.shutdownPingSender.enabled" = false;
        "toolkit.telemetry.updatePing.enabled" = false;
        "toolkit.telemetry.bhrPing.enabled" = false;
        "toolkit.telemetry.firstShutdownPing.enabled" = false;
        "toolkit.telemetry.coverage.opt-out" = true;
        "toolkit.coverage.opt-out" = true;
        "toolkit.coverage.endpoint.base" = "";
        "browser.newtabpage.activity-stream.feeds.telemetry" = false;
        "browser.newtabpage.activity-stream.telemetry" = false;
        "datareporting.usage.uploadEnabled" = false;

        /** EXPERIMENTS ***/
        "app.shield.optoutstudies.enabled" = false;
        "app.normandy.enabled" = false;
        "app.normandy.api_url" = "";
        "nimbus.rollouts.enabled" = false;

        /** CRASH REPORTS ***/
        "breakpad.reportURL" = "";
        "browser.tabs.crashReporting.sendReport" = false;
        "browser.crashReports.unsubmittedCheck.enabled" = false;
        "extensions.getAddons.showPane" = false;
        "extensions.htmlaboutaddons.recommendations.enabled" = false;
        "browser.discovery.enabled" = false;
        "browser.shell.checkDefaultBrowser" = false;
        "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons" = false;
        "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features" = false;
        "browser.preferences.moreFromMozilla" = false;
        "browser.aboutConfig.showWarning" = false;
        "browser.startup.homepage_override.mstone" = "ignore";
        "browser.aboutwelcome.enabled" = false;
        "browser.profiles.enabled" = true;

        /** THEME ADJUSTMENTS ***/
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "browser.compactmode.show" = true;
#        "browser.privateWindowSeparation.enabled" = false; // WINDOWS

        /** AI ***/
        "browser.ai.control.default" = "blocked";
        "browser.ml.enable" = false;
        "browser.ml.chat.enabled" = false;
        "browser.ml.chat.menu" = false;
        "browser.tabs.groups.smart.enabled" = false;
        "browser.ml.linkPreview.enabled" = false;

        /** FULLSCREEN NOTICE ***/
        "full-screen-api.transition-duration.enter" = "0 0";
        "full-screen-api.transition-duration.leave" = "0 0";
        "full-screen-api.warning.timeout" = 0;

        /** URL BAR ***/
        "browser.urlbar.trending.featureGate" = false;

/*        
        "browser.newtabpage.activity-stream.default.sites" = "";
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredCheckboxes" = false;
*/
        /** DOWNLOADS ***/
        "browser.download.manager.addToRecentDocs" = false;

        /** PDF ***/
        "browser.download.open_pdf_attachments_inline" = true;

        /** TAB BEHAVIOR ***/
        "findbar.highlightAll" = true;
        "browser.bookmarks.openInTabClosesMenu" = false;
      };
    bookmarks = {
      force = true;
      settings = [
        {
          toolbar = true;  # <- global toolbar 
          bookmarks = [
            { 
              name = "My BookMarks";
              bookmarks = [
                {
                  name = "Password manager"; 
                  url = "https://vaultwarden.(my website)";
                }
                {
                  name = "Notes";
                  url = "https://notes.(my website)";
                }
                {
                  name = "blog"; 
                  url = "https://blog.(my website)";
                }
                {
                  name = "Nextcloud";
                  url = "https://nextcloud.(my website)";
                }
              ];
            }
          ];
        }
      ];  
    };
      containers = {
        goon = {
          color = "green";
          icon = "circle";
          id = 3;
        };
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
          searx1 = {
            name = "SearXNG1";
            urls = [
              {
                template = "https://searxng.(my website)/search?q={searchTerms}";
              }
            ];
            iconMapObj."16" =
              "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/searxng.svg";
            definedAliases = [ "@searx1" ];
          };

          hister = {
            name = "Hister";
            urls = [
              {
                template = "http://hister.(my website)/?q={searchTerms}"; 
              }
            ];
            iconMapObj."16" =
              "https://hister.org/logo.png";
            definedAliases = [ "@hister" ];
          };
        };
      
        default = "searx";
        order = [ "searx" "searx1" "hister" "ddg" ];
      };
      
      extensions.packages =
        with (pkgs.callPackage
          (inputs.nur-expressions + "/pkgs/firefox-addons")
          {
            buildMozillaXpiAddon =
              { pname, version, addonId, url, sha256, meta, ... }:
              pkgs.stdenv.mkDerivation {
                name = "${pname}-${version}";
                inherit meta;
                src = pkgs.fetchurl { inherit url sha256; };
                passthru = { inherit addonId; };
                preferLocalBuild = true;
                allowSubstitutes = true;
                buildCommand = ''
                  dst="$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}"
                  mkdir -p "$dst"
                  install -v -m644 "$src" "$dst/${addonId}.xpi"
                '';
              };
          });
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

  programs.git = {
    settings.user = {
      name  = "name";
      email = "name@(my website)";
    };
  };

  programs.kitty = lib.mkForce {
    enable = true;
    settings = {
      confirm_os_window_close = 0;
      dynamic_background_opacity = true;
      enable_audio_bell = false;
      mouse_hide_wait = "-1.0";
      window_padding_width = 10;
      background_opacity = "0.75";
      background_blur = 5;
      symbol_map = let
        mappings = [
          "U+23FB-U+23FE"
          "U+2B58"
          "U+E200-U+E2A9"
          "U+E0A0-U+E0A3"
          "U+E0B0-U+E0BF"
          "U+E0C0-U+E0C8"
          "U+E0CC-U+E0CF"
          "U+E0D0-U+E0D2"
          "U+E0D4"
          "U+E700-U+E7C5"
          "U+F000-U+F2E0"
          "U+2665"
          "U+26A1"
          "U+F400-U+F4A8"
          "U+F67C"
          "U+E000-U+E00A"
          "U+F300-U+F313"
          "U+E5FA-U+E62B"
        ];
      in
        (builtins.concatStringsSep "," mappings) + " Symbols Nerd Font";
    };
  };
  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.11"; # has to be here but doesn't really matter.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [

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
    "org/cinnamon" = {
      enabled-applets = [
        "panel1:left:0:menu@cinnamon.org:0"
        "panel1:left:2:grouped-window-list@cinnamon.org:2"
        "panel1:right:0:systray@cinnamon.org:3"
        "panel1:right:1:xapp-status@cinnamon.org:4"
        "panel1:right:2:notifications@cinnamon.org:5"
        "panel1:right:3:printers@cinnamon.org:6"
        "panel1:right:4:removable-drives@cinnamon.org:7"
        "panel1:right:5:keyboard@cinnamon.org:8"
        "panel1:right:6:favorites@cinnamon.org:9"
        "panel1:right:7:network@cinnamon.org:10"
        "panel1:right:8:sound@cinnamon.org:11"
        "panel1:right:9:power@cinnamon.org:12"
        "panel1:right:10:calendar@cinnamon.org:13"
        "panel1:right:11:cornerbar@cinnamon.org:14"
      ];

      panels-height = [ "1:40" ];
      panels-autohide = [ "1:intel" ];
      panel-zone-symbolic-icon-sizes =
        ''[{"panelId": 1, "left": 28, "center": 28, "right": 16}]'';
    };

    "org/cinnamon/desktop/background" = {
      picture-uri = "file:///etc/nixos/home-manager/assets/wallpapers";
      picture-options = "slideshow";
      color-shading-type = "solid";
      primary-color = "#000000";
      secondary-color = "#000000";
    };

    "org/cinnamon/desktop/interface" = {
      gtk-theme = "Mint-Y-Dark-Blue";
      icon-theme = "Mint-Y-Blue";
      color-scheme = "prefer-dark";
    };

    "org/cinnamon/desktop/applications/terminal" = {
      exec = "ratty";
      exec-arg = "";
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


{ pkgs, config, ... }:

  # Searxng - SearXNG is a free internet metasearch engine which aggregates results from various search services and databases. Users are neither tracked nor profiled.
let
  # Use the same Python interpreter as the SearXNG package.
  python = pkgs.python3;
  aiOverview = python.pkgs.callPackage ../addons/searxng-addon.nix { };

  searxngWithAiOverview = pkgs.searxng.overridePythonAttrs (old: {
    propagatedBuildInputs =
      (old.propagatedBuildInputs or [ ]) ++ [ aiOverview ];
  });
in
{
  services.searx = {
    enable = true;
    package = searxngWithAiOverview;
    settings = {
      plugins."ai_overview.plugin.SXNGPlugin".active = true;
      outgoing.networks.ai_overview = {
        enable_http = true;
        retries = 0;
      };
      search = {
        formats = [
          "html"
          "json"
        ];
      };
      server = {
        port = 8888;
        bind_address = "127.0.0.1";
        secret_key = "X*9yZnAkl9^m^FwoMg^nYLRNqU&"; # random key I gen, change if you want
      };
      general = {
        debug = false;
        instance_name = "Ceo Of Fish SearXNG Instance"; 
        donation_url = false;
        contact_url = false;
        privacypolicy_url = false;
        enable_metrics = false;
      };
      ui = {
        infinite_scroll = true;
        center_alignment = true;
        default_theme = "simple";
        theme_args.simple_style = "black";
        search_on_category_select = false;
      };
      outgoing = {
/*        networks.ai_overview = {
          enable_http = true; # Set false if your model endpoint uses HTTPS.
          retries = 0;
        };*/
        request_timeout = 7.0; # I have bad WiFi, increase or decrease based on needs
        max_request_timeout = 15.0;
      };
      engines = [
        {
          name = "bing";
          disabled = false;
          weight = 0.4;
        }
        {
          name = "brave"; 
          disabled = true; # brave is having some supid "http://go." links
          weight = 0.4;
        }
        {
          name = "Hister";
          engine = "json_engine";
          weight = 0.4;
          shortcut = "mls";
          categories = [ "general" ];
          paging = false; 
          search_url = "https://hister.tyson.land/search?q={query}&format=json";
          results_query = "documents";
          url_query = "url";
          title_query = "title";
          content_query = "metadata/description";
          thumbnail_query = true;
        }
#        {
#          name = "example";
#          disabled = true/false; # note, setting this to false will cause the search engine to be enabled by default.
#          weight = 0.4;
#        }
      ];
    };
  };
  systemd.services.searx = {
    environment = {
      PYTHONPATH = "${aiOverview}/${python.sitePackages}";
      AI_OVERVIEW_BACKEND = "ollama";
      AI_OVERVIEW_MODEL = "qwen3:0.6b";
      AI_OVERVIEW_ENDPOINT = "http://127.0.0.1:11434/api/chat";
    };
  };
#    # Hister - Your Own Search Engine
#  services.hister = {
#    enable = true;

  # Optional: Set via Nix options. These take precedence over the config file.
  # port = 4433;
  # dataDir = "/var/lib/hister";
  # openFirewall = true; # NixOS only
  # configPath = /path/to/config.yml;
  # environmentFile = "/run/secrets/hister.env";

#    settings = {
 #     app = {
  #      search_url = "http://127.0.0.1:8888/search?q={query}"; # I use searxng so you may wanna change this if you disable searxng!!
   #     log_level = "info";
    #  };
     # server = {
      #  base_url = "http://100.100.100.102:4433"; # note that the firefox blocks outbound connections however you should still check!
       # address = "0.0.0.0:4433"; # netbird IP, change to 172.0.0.1 if you want only this device to access it!!!
        #database = "db.sqlite3";
#      };
 #   };
  #};
}

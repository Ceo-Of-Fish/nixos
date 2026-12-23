{ pkgs, config, lib, ... }:
{
  options.modules.searxng.enable =
    lib.mkEnableOption "searxng";

  config = lib.mkIf config.modules.searxng.enable {
    services.searx = {
      enable = true;
      settings = {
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
          request_timeout = 5.0; 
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
  }; 
}

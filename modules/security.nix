{ config, pkgs, lib, ... }:
{
  options.modules.security.enable =
    lib.mkEnableOption "Security items";

  config = lib.mkIf config.modules.security.enable {
    ## SSH
    services.openssh = {
      enable = true;
      openFirewall = true;
      settings = {
       PasswordAuthentication = false;
        KbdInteractiveAuthentication = true;
        PermitRootLogin = "no"; 
        AllowUsers = [ "banana" ];
        MaxAuthTries = 3;
        PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
      };
    };
    ## Doas
    security = {
      sudo.enable = false; # removes gross sudo
      doas = {
        enable = true;
        extraRules = [{
          users = [ "banana" ];
         # Optional, retains environment variables while running commands 
         # e.g. retains your NIX_PATH when applying your config
          keepEnv = true; 
          persist = true;  # Optional, only require password verification a single time
        }];
      };
    };
     
  };
}

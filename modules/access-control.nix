{ config, lib, ... }:
{
  options.modules.access-control.enable =
    lib.mkEnableOption "access control";

  config = lib.mkIf config.modules.access-control.enable {
    environment.systemPackages = with pkgs; [
      services.openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = true;
        PermitRootLogin = "yes"; 
        AllowUsers = [ "banana" "root"];
        MaxAuthTries = 3;
        PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
      };
    };
  # doas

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

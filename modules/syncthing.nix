{ config, pkgs, lib, ... }:
{
  options.modules.syncthing.enable =
    lib.mkEnableOption "The syncing tool";

  config = lib.mkIf config.modules.syncthing.enable {
    services.syncthing = {
      enable = true;
      user = "banana";
      group = "users";
      dataDir = "/home/banana/.local/share/syncthing";
      configDir = "/home/banana/.config/syncthing";

      openDefaultPorts = true;

      settings = {
        devices = {
          "T490" = { id = "L3KQYQU-GRAF7ST-BQSX4MT-PKEACAC-ZGDEE2D-IUCR7JT-VYUVUN6-QFGCEQD"; };
#          "example-name" = { id = "example ID"; };
          "Phone" = { = "ZPQ5JHN-4VT6R3J-KBLBSLX-SYGOL65-EP6CYFA-7IHDWMJ-IWWA7YD-INB5VQL"; };
       };
      }; 

      folders = {
        "Desktop" = {
          path = "/home/banana/Desktop";
          devices = [ "T490" ];
        };

        "Documents" = {
          path = "/home/banana/Documents";
          devices = [ "T490" ];
        };

        "Obsitian Notes" = {
          path = "/home/banana/Notes";
          devices = [ "T490" "Phone" ];
        };
      };
      options = {
        globalAnnounceEnabled = true;
        listenAddresses = [
          "default"
          "relay://169.58.254.128:22067/?id=RI2XIA2-6ZIEEH3-7G2KPSP-O4RXA7T-IPBF7KN-HY3XFFM-BWGDGW7-WUZPCAN&networkTimeout=2m0s&pingInterval=1m0s&providedBy=my+VPS"
        ]; 
      };
    };
  };
}

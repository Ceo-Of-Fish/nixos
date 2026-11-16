{ config, pkgs, ... }:

{
  sops.secrets.syncthing-relay-token = {
    sopsFile = ../secrets.yaml;
    owner = "banana";
    group = "users";
    mode = "0440";
  };
  sops.templates."syncthing-relay-url" = {
    content = "relay://169.58.254.128:22067/?id=RI2XIA2-6ZIEEH3-7G2KPSP-O4RXA7T-IPBF7KN-HY3XFFM-BWGDGW7-WUZPCAN&token=${config.sops.placeholder.syncthing-relay-token}";
    owner = "banana";
    group = "users";
    mode = "0400";
  };

  services.syncthing = {
    enable = true;
    user = "banana";
    group = "users";
    dataDir = "/home/banana/.local/share/syncthing";
    configDir = "/home/banana/.config/syncthing";

    openDefaultPorts = true;

    settings = {
      devices = {
        "T490" = { id = "YUBF76I-BLP7ZOF-CHVYMFX-BOZXD5A-XRUIVZU-6SNKOHQ-IKNI34R-LFGH3A5"; };
        "white-laptop" = { id = "4VXJXY5-GOOGOPE-URKXFKY-PKDA7BR-QNSOCPM-MLLYIGV-IMUOK6U-U2VNKAG"; };          
        "X140e" = { id = "GRUTYFF-WV3CJDF-3COPVNU-G46BLRF-U447J3G-B6EETWJ-UKF5UZH-6BIM5QF"; };
        "Purple-laptop" = { id = "NN7QVYT-RV7HOQW-T244WQT-OJOR4WY-OONJPHL-LJHCCFX-UGIW5IO-VH5MSQC"; };
#        "Vps" = { id = ""; }; # this is gonna hold my files as a storage server 
#        "example-name" = { id = "example ID"; };
      };
    };

    folders = {
      "Desktop" = {
        path = "/home/banana/Desktop";
        devices = [ "T490" "white-laptop" "Purple-laptop" "X140e" ];
      };

      "Documents" = {
        path = "/home/banana/Documents";
        devices = [ "T490" "white-laptop" "Purple-laptop" "X140e" ];
      };
    };
    options = {
      globalAnnounceEnabled = false;
      listenAddresses = [
        "default"
        "relay://169.58.254.128:22067/?id=RI2XIA2-6ZIEEH3-7G2KPSP-O4RXA7T-IPBF7KN-HY3XFFM-BWGDGW7-WUZPCAN&networkTimeout=2m0s&pingInterval=1m0s&providedBy=my+VPS"
      ]; 
    };
  };
}

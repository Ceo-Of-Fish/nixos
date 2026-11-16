{ config, pkgs, ... }:
{
  sops.secrets = {
    banana_password_hash.neededForUsers = true;
    root_password_hash.neededForUsers = true;
  };

  users.users.banana = {
    isNormalUser = true;
    description = "banana";
    extraGroups = [ "networkmanager" "nixos-edit" ];
    shell = pkgs.fish; # sets the shell to Fish,
    hashedPasswordFile = config.sops.secrets.banana_password_hash.path; # uses sops 
    packages = with pkgs; [
#      this should be done through home-manager
    ];
  };
  users.users.root.hashedPasswordFile = config.sops.secrets.root_password_hash.path;
#  ssh keys
  users.users.banana.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOQv77sdYeIbtfALLxbiumReGxlJLB21oCRD5lnrThLj banana" # my main non-root user
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOQv77sdYeIbtfALLxbiumReGxlJLB21oCRD5lnrThLj root" # root
  ];
  users.groups.nixos-edit = {};

  systemd.tmpfiles.settings."10-nixos-edit"."/etc/nixos".d = {
    user = "root";
    group = "nixos-edit";
    mode = "2775";
  };
}

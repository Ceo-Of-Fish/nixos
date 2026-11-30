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
/* I am gonna configure this in the future
  sops.secrets."ssh/private_key" = {
    owner = "banana";
    mode = "0400";
  };
*/
  users.users.root.extraGroups = [ "nixos-edit" ];
  users.users.root.hashedPasswordFile = config.sops.secrets.root_password_hash.path;
#  ssh keys
  users.users.banana.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOQv77sdYeIbtfALLxbiumReGxlJLB21oCRD5lnrThLj banana" # my main non-root user
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOQv77sdYeIbtfALLxbiumReGxlJLB21oCRD5lnrThLj root" # root
  ];

  /* allow users under the nixos-edit group to edit items inside of /etc/nixos while still being owned by root */
  users.groups.nixos-edit = {};
  environment.systemPackages = [ pkgs.acl ];

  systemd.tmpfiles.settings."10-nixos-edit"."/etc/nixos".d = {
    user = "root";
    group = "nixos-edit";
    mode = "2775";
  };

}

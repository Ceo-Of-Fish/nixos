{ config, pkgs, ... }:
{
  users.users.banana = {
    isNormalUser = true;
    description = "banana";
    extraGroups = [ "networkmanager" ];
    shell = pkgs.fish; # sets the shell to Fish, 
    packages = with pkgs; [
#      this should be done through home-manager
    ];
  };
#  ssh keys
  users.users.banana.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOQv77sdYeIbtfALLxbiumReGxlJLB21oCRD5lnrThLj banana" # my main non-root user
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOQv77sdYeIbtfALLxbiumReGxlJLB21oCRD5lnrThLj root" # root
  ];
}

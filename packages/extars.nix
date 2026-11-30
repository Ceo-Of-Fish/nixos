{ pkgs, config, ... }:
{
  environment.systemPackages = [
    pkgs.quick-webapps
  ];
}

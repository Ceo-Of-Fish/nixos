{ pkgs, config, lib, ... }:
{
  options.packages.extars.enable =
    lib.mkEnableOption "extars";
  config = lib.mkIf config.packages.extars.enable {
    environment.systemPackages = [
    ];
  };
}

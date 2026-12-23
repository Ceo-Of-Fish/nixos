{ config, pkgs, lib, ... }:
{
  options.LOCATION.NAME.enable =
    lib.mkEnableOption "THEDESC";

  config = lib.mkIf config.LOCATION.NAME.enable {
  # options here
  };
}

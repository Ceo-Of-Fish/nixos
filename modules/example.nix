{ config, pkgs, lib, ... }:
{
  options.modules.NAME.enable =
    lib.mkEnableOption "THEDESC";

  config = lib.mkIf config.modules.NAME.enable {
  # options here
  };
}

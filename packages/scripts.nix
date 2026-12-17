{ pkgs, config, lib, ... }:
{
  options.packages.scripts.enable =
    lib.mkEnableOption "scripts";
  config = lib.mkIf config.packages.scripts.enable {
    environment.systemPackages = with pkgs; [
      (writeShellApplication {
        name = "update";
  #      runtimeInputs = [ ];
        text = builtins.readFile ./scripts/update.sh;
      })
  /*    (writeShellApplication {
        name = "upgrade";
  #      runtimeInputs = [ ];
        text = builtins.readFile ./scripts/upgrade.sh;
      }) */
      (writeShellApplication {
        name = "askfish";
  #      runtimeInputs = [ ];
        text = builtins.readFile ./scripts/askfish.sh;
      })
    ];
  };
}

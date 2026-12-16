{ pkgs, config, ... }:
{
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
}

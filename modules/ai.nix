{ pkgs, config, lib, ... }:
{
  options.modules.ai.enable =
    lib.mkEnableOption "Ai stuff";

  config = lib.mkIf config.modules.ai.enable {
    environment.systemPackages = [
      pkgs.nodejs # if I start using this for other htings I may move this
      pkgs.qwen-code
    ];

    services.ollama = {
      enable = true;
      # Optional: preload models, see https://ollama.com/library
      loadModels = [ "llama3.2:3b" "qwen3:0.6b" "deepseek-r1:1.5b" ];
    };
  };
}

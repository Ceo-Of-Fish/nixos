{ pkgs, config, ... }:
{

  environment.systemPackages = [
    pkgs.nodejs # if I start using this for other htings I may move this
  ];

  services.ollama = {
    enable = true;
    # Optional: preload models, see https://ollama.com/library
    loadModels = [ "llama3.2:3b" "qwen3:0.6b" "deepseek-r1:1.5b" ];
  };
  services.open-webui = {
    enable = false;
  };
}

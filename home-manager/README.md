in home-manager configs make sure to add this line when importing anything into home-manager!!!

  home-manager.users = lib.mkIf config.modules.home-manager {
    banana.imports = [
      ../home-manager/file-you-want-imported.nix
    ];
  };

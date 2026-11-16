{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url =
      "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";


#    ratty-nixpkgs.url = "github:imnotpoz/nixpkgs/ratty-x11";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hytale-launcher.url = "github:JPyke3/hytale-launcher-nix";
  };

  outputs = inputs@{
    nixpkgs,
    home-manager,
    hytale-launcher,
    agenix,
    ...
  }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = {
        inherit inputs;
      };

      modules = [
/*-----------------------------------------Imporated moudles--------------------------------------*/
        ./hardware-configuration.nix
        ./configuration.nix
/*-----------------------------------------Home Manager-------------------------------------------*/
        home-manager.nixosModules.home-manager
        {

          environment.systemPackages = [
            hytale-launcher.packages.x86_64-linux.default
          ];

          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = {
            inherit inputs;
          };

          home-manager.users.banana = ./home-manager/cinnamon.home.nix;
          home-manager.backupFileExtension = "hmbackup";
        }
      ];
    };
  };
}

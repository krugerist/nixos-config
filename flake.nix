{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    preservation.url = "github:nix-community/preservation";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    chaotic = {
      url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs = {nixpkgs, ...} @ inputs: let
    system = "x86_64-linux";
    stateVersion = "26.11";
    lib = nixpkgs.lib;
    hosts = builtins.attrNames (
      lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./nixos/hosts)
    );

    nixosModules = with inputs; [
      chaotic.nixosModules.nyx-overlay
      disko.nixosModules.disko
      lanzaboote.nixosModules.lanzaboote
      preservation.nixosModules.default
      home-manager.nixosModules.home-manager
      nix-flatpak.nixosModules.nix-flatpak
    ];

    homeManagerModules = with inputs; [
      nix-index-database.homeModules.default
      nixcord.homeModules.nixcord
    ];

    mkHost = hostname:
      lib.nixosSystem {
        specialArgs = {inherit lib stateVersion;};
        modules =
          nixosModules
          ++ [
            ./nixos/default.nix
            (./nixos/hosts + "/${hostname}")
            {
              nixpkgs.hostPlatform = system;
              networking.hostName = hostname;
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "hm-bak";
                extraSpecialArgs = {inherit inputs;};
                sharedModules = homeManagerModules;
              };
            }
          ];
      };
  in {
    nixosConfigurations = lib.genAttrs hosts mkHost;
    formatter.${system} = nixpkgs.legacyPackages.${system}.alejandra;
  };
}

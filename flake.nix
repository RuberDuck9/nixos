{

  description = "Main NixOS Config";

  inputs = {
    # base nix pkgs
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    # home manager
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # custom derivations
    subminer-flake.url = "git+ssh://git@github.com/RuberDuck9/subminer-flake";
    anki-fork-flake.url = "git+ssh://git@github.com/RuberDuck9/anki?lfs=1";
  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }:
    let
      mkHost = machine: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs machine; };
        modules = [ 
          ./configuration.nix 
          home-manager.nixosModules.home-manager {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "bkup";
              extraSpecialArgs = { inherit inputs machine; };
              users.luke = import ./home/luke.nix;
            };
          }
        ];
      };
    in {
      nixosConfigurations = {
        desktop = mkHost "desktop";
        laptop = mkHost "laptop";
      };
    };

}

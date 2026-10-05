{
  description = "meow's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixpkgs-gsr.url = "github:NixOS/nixpkgs/b18a4b9";

    areofyl-fetch = {
      url = "github:areofyl/fetch";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    twintaillauncher = {
      url = "github:axioncs/twintaillauncher-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    concord = {
      url = "github:chojs23/concord";
    };

    windscribe = {
      url = "github:Varmisanth/windscribe-nixos";
    };
  };

  outputs =
    inputs@{ self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
    in
    {
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;

      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          {
            system.configurationRevision = self.rev or self.dirtyRev or null;
          }
          ./configuration.nix
        ];
      };
    };
}

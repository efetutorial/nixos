{
  description = "meow's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Pinned nixpkgs for gpu-screen-recorder.
    nixpkgs-gsr.url = "github:NixOS/nixpkgs/b18a4b9";

    nur.url = "github:nix-community/NUR";

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=v0.8.0";

    # Pinned nixpkgs for audacity and the patchelf used to build VMware.
    nixpkgs-audacity.url = "github:NixOS/nixpkgs/7fd4004d0511991fff3a0524856a9be09e28c5f0";

    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    areofyl-fetch = {
      url = "github:areofyl/fetch";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    inputs@{ self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
    in
    {
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;

      checks.${system}.niri-config =
        let
          host = self.nixosConfigurations.nixos;
          niriConfig = host.config.environment.etc."niri/config.kdl".source;
        in
        host.pkgs.runCommand "check-niri-config"
          { nativeBuildInputs = [ host.config.programs.niri.package ]; }
          ''
            niri validate --config ${niriConfig}
            touch "$out"
          '';

      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          inputs.home-manager.nixosModules.home-manager
          inputs.nur.modules.nixos.default
          inputs.nix-flatpak.nixosModules.nix-flatpak
          inputs.lanzaboote.nixosModules.lanzaboote
          {
            system.configurationRevision = self.rev or self.dirtyRev or null;
          }
          ./configuration.nix
        ];
      };
    };
}

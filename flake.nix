{
  description = "Dotfiles / NixOS configuration for legion-16irx8";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs25.url = "github:NixOS/nixpkgs/nixos-25.11"; 
  };

  outputs = { self, nixpkgs25, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs25 = import nixpkgs25 { inherit system; };
      in {
        nixosConfigurations = {
          legion-16irx8 = pkgs25.lib.nixosSystem {
            inherit system;
            modules = [
              ./hosts/legion-16irx8/configuration.nix
            ];
          };
        };
      }
    );
}
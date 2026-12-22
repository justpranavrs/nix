{
  description = "justpranavrs NixOS Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }:
    let
      # details about the nix flake.
      flake = {
        root = "/home/justpranavrs/nix"; # root directory where flake.nix resides in this system
      };

      # Creates a New Host.
      mkHost =
        {
          hostname,
          system,
          hostModules ? [ ],
        }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit flake hostname home-manager;
          };

          modules = [
            ./options # options for the host
            ./hosts/${hostname}
            ./users/home.nix
          ]
          ++ hostModules;
        };
    in
    {
      # formatter for the nix code.
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;

      # Declares all the NixOS Configurations.
      nixosConfigurations = {
        justprslegion = mkHost {
          hostname = "justprslegion";
          system = "x86_64-linux";
          hostModules = [ ./users/justpranavrs ];
        };
      };
    };
}

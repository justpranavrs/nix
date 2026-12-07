{
  description = "justpranavrs NixOS Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs =
    { self, nixpkgs, ... }:
    let
      # Creates a New Host.
      mkHost =
        {
          hostname,
          system,
          hostModules ? [ ],
        }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit hostname; };

          modules = [
            ./hosts/${hostname}
          ]
          ++ hostModules; # Additional modules
        };
    in
    {
      # Declares all the NixOS Configurations.
      nixosConfigurations = {
        justprslegion = mkHost {
          hostname = "justprslegion";
          system = "x86_64-linux";
        };
      };
    };
}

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
          specialArgs = {
            inherit hostname;
          };

          modules = [
            ./options # options for the host
            ./hosts/${hostname}
          ]
          ++ hostModules;
        };
    in
    {
      # Formatter output for the Nix code.
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;

      # Declares all the NixOS Configurations.
      nixosConfigurations = {
        justprslegion = mkHost {
          hostname = "justprslegion";
          system = "x86_64-linux";
          hostModules = [ users/justpranavrs.nix ];
        };
      };
    };
}

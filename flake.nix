{
  description = "justpranavrs NixOS configuration";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  };

  outputs = { self, nixpkgs, ... } : 
  let
    hostname = "justprslegion";
    system = "x86_64-linux";
  in
  {
    nixosConfigurations.justprslegion = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit hostname; };

      modules = [
       ./configuration.nix
      ];
    };
  };
}

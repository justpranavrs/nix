# Home Manager
{ home-manager, flake, ... }:

{
  imports = [ home-manager.nixosModules.home-manager ];

  home-manager = {
    useGlobalPkgs = true; # uses the systems nixpkgs
    useUserPackages = true; # installs packages into the user profile
    backupFileExtension = "bak"; # backup file extension when the file already exists

    # arguments that can be passed to every module in home manager.
    extraSpecialArgs = { inherit flake; };
  };
}

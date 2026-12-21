# Home Manager
{ config, pkgs, ... }:

{
  imports = [
    ./packages.nix # user packages
    ./utils.nix # other utilities

    # submodules
    ./git # git
    ./docker # docker
    ./terminal # terminal emulator
    ./xkb # keyboard configuration
    ./yazi # terminal file manager
  ];

  programs.home-manager.enable = true; # install home-manager to $PATH
  home.stateVersion = "26.11"; # state version indicates which default settings are to be used.
}

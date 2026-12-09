{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    # Modules
    ../../modules/audio.nix
    ../../modules/boot.nix
    ../../modules/console.nix
    ../../modules/display.nix
    ../../modules/docker.nix
    ../../modules/fonts.nix
    # ../../modules/greet.nix
    ../../modules/localisation.nix
    ../../modules/network.nix
    ../../modules/nvidia.nix
    ../../modules/swap.nix
    ../../modules/xkb.nix

    # Users
    ../../users/justpranavrs.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ]; # allow the usage of flakes.
  nixpkgs.config.allowUnfree = true; # allow installation of proprietary software.
  programs.nix-index = {
    enable = true;
    enableZshIntegration = true;
  }; # a file database for nixpkgs.

  # Shell
  programs.zsh = {
    enable = true;
    enableCompletion = false; # taken care by users.
  };

  # Packages installed in system profile.
  environment.systemPackages = with pkgs; [
    git
    vim
    wget
  ];

  system.stateVersion = "26.11"; # DO NOT EDIT THIS.
}

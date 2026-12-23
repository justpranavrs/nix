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

    # Include the options for the host.
    ./options.nix

    # Include the storage configuration for the host.
    ./storage.nix

    # Modules
    ../../modules/boot
    ../../modules/network
    ../../modules/nvidia
    ../../modules/ollama
    ../../modules/swap

    ../../modules/audio.nix
    ../../modules/bluetooth.nix
    ../../modules/desktop.nix
    ../../modules/docker.nix
    ../../modules/locale.nix
    ../../modules/nix.nix
  ];

  # Shell
  programs.zsh = {
    enable = true;
    enableCompletion = false; # taken care by users.
    # this disable compinit too.
  };

  # Packages installed in system profile.
  environment.systemPackages = with pkgs; [
    git
    vim
    wget
  ];

  system.stateVersion = "26.11"; # DO NOT EDIT THIS.
}

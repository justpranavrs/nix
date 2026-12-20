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
    ../../modules/audio.nix
    ../../modules/bluetooth.nix
    ../../modules/boot.nix
    ../../modules/desktop.nix
    ../../modules/docker.nix
    ../../modules/locale.nix
    ../../modules/networking.nix
    ../../modules/nvidia.nix
    ../../modules/ollama.nix
    ../../modules/swap.nix
  ];

  nix = {
    # nix-collect-garbage
    gc = {
      automatic = true; # runs the garbage collector automatically.
      dates = "weekly"; # how often the garbage collection is performed.
    };

    # deduplicates identical files in nix-store which reduces disk usage.
    optimise = {
      # uses a systemd timer to run it automatically every week
      automatic = true;
      dates = "weekly";
    };

    settings.experimental-features = [
      "nix-command"
      "flakes"
    ]; # allow the usage of flakes.
  };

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

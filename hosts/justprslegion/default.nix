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

    # Modules
    ../../modules/audio.nix
    ../../modules/bluetooth.nix
    ../../modules/boot.nix
    ../../modules/desktop.nix
    ../../modules/docker.nix
    ../../modules/locale.nix
    ../../modules/network.nix
    ../../modules/nvidia.nix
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

  # Btrfs filesystems actually mounts subvolumes as metadata in the filesystem on disk.
  # hardware-configuration.nix which is queried by the system, can only identify the subvolumes but not the options.
  # The options on the subvolumes are never stored on disk as metadata and are therefore not persistent rather
  # they are set by the system. NixOS when it rebuilds the systems, sees these options and applies to the
  # btrfs filesystem for that boot.
  # Btrfs filesystem can have only one compression algorithm per filesystem, so setting docker to "compress=zstd:1"
  # was not possible.
  fileSystems."/".options = [
    "compress=zstd:3" # default compress setting for zstd is 3 levels.
    "noatime" # don't update the file "last accessed" setting unless file is written.
  ];
  fileSystems."/home".options = [
    "compress=zstd:3"
    "noatime"
  ];
  fileSystems."/nix".options = [
    "compress=zstd:3"
    "noatime"
  ];
  fileSystems."/var/log".options = [
    "compress=zstd:3"
    "noatime"
  ];
  fileSystems."/var/lib/docker".options = [
    "compress=zstd:3"
    "noatime"
  ];

  # Enable scrub for btrfs which handles integrity of data in blocks with checksums.
  services.btrfs.autoScrub = {
    enable = true;
    interval = "monthly"; # monthly check
    fileSystems = [ "/" ];

    # fsck is default enabled in btrfs from filesystems.<name> and scrub verifies integrity.
  };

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

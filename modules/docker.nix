# Docker
{ pkgs, ... }:

{
  # Enable docker and set storage driver to btrfs
  virtualisation.docker = {
    enable = true;
    storageDriver = "btrfs";
  };

  # add docker-compose as a system-wide package.
  environment.systemPackages = with pkgs; [
    docker-compose
  ];
}

# Docker
{ pkgs, ... }:

{
  # Enable docker and set storage driver to btrfs
  virtualisation.docker = {
    enable = true;
    storageDriver = "btrfs";
  };

  # Add docker-compose
  environment.systemPackages = with pkgs; [
    docker-compose
  ];
}

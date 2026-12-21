# Docker
{ pkgs, ... }:

{
  imports = [ ./lazydocker.nix ];

  home.packages = with pkgs; [
    dockerfmt # formatter for docker
  ];
}

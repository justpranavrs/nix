# Quickshell
{ config, lib, ... }:

{
  programs.quickshell.enable = lib.mkDefault true; # enable quickshell

  # $XDG_CONFIG_HOME/quickshell
  xdg.configFile."quickshell" = lib.mkIf config.programs.quickshell.enable {
    source = ./qs;
    target = "quickshell";
  };
}

# Quickshell
{ config, lib, ... }:

{
  programs.quickshell.enable = lib.mkDefault true; # enable quickshell

  # $XDG_CONFIG_HOME/quickshell
  xdg.configFile."quickshell" = lib.mkIf config.programs.quickshell.enable {
    source =
      if config.dotfiles.hotReload then
        config.lib.file.mkOutOfStoreSymlink "${config.dotfiles.root}/quickshell/qs"
      else
        ./qs;
    target = "quickshell";
  };
}

# Niri
{ config, lib, ... }:

{
  imports = [
    ./inputs.nix # input devices
    ./layout.nix # layout of windows
    ./keybinds.nix # custom keybinds
    ./windows.nix # window rules
  ];

  wayland.windowManager.niri = {
    enable = (lib.getName config.user.windowManager == "niri"); # enable niri only if user sets in option
    package = config.user.windowManager;

    # $XDG_CONFIG_HOME/niri/config.kdl
    settings = {
      # Skips the initial display of the "hotkey-menu" at startup of niri.
      hotkey-overlay.skip-at-startup = { };

      # The path where screenshots are saved.
      screenshot-path = "${config.home.homeDirectory}/images/screenshots/%Y-%m-%d %H-%M-%S.png";

      # Startup Script
      spawn-sh-at-startup = "${config.xdg.binHome}/niri/startup.zsh";
    };
  };

  home.file."niri-start" = {
    source = ./bin/startup.zsh;
    target = "${config.xdg.binHome}/niri/startup.zsh";
  };
}

# Fuzzel
{ config, ... }:

let
  userTheme = config.user.theme;
  userPalette = userTheme.palette;

  toFuzzelColor = hex: "${builtins.replaceStrings [ "#" ] [ "" ] hex}ff"; # retrieve "RRGGBBAA" from "#RRGGBB"
in
{
  home.file."fuzzel" = {
    source = ./bin; # source of scripts
    recursive = true; # recursively link all scripts as symlinks
    target = ".local/bin/fuzzel/"; # target of scripts
  };

  programs.fuzzel = {
    enable = true;

    # $XDG_CONFIG_HOME/fuzzel/fuzzel.ini
    settings = {
      main = {
        font = "${userTheme.font.name}:size=15";
        prompt = "@";
        icon-theme = "Adwaita";
        fields = "name";
        width = 30;
        horizontal-pad = 20;
        vertical-pad = 12;
        inner-pad = 8;
        layer = "overlay";
      };

      colors = {
        background = toFuzzelColor userPalette.background;
        text = toFuzzelColor userPalette.foreground;
        prompt = toFuzzelColor userPalette.color4;
        match = toFuzzelColor userPalette.color6;
        selection = toFuzzelColor userPalette.selection_background;
        selection-text = toFuzzelColor userPalette.selection_foreground;
        selection-match = toFuzzelColor userPalette.color5;
        border = toFuzzelColor userPalette.color4;
      };

      border = {
        width = 2;
        radius = 12;
      };
    };
  };
}

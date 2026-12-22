# Termshark
{ config, pkgs, ... }:

let
  userPalette = config.user.theme.palette;
  tomlFormat = pkgs.formats.toml { };

  termsharkTheme = tomlFormat.generate "default-truecolor.toml" {
    default = {
      background = userPalette.background;
      foreground = userPalette.foreground;
      tint = userPalette.selection_background;
      cursor = userPalette.cursor;
      cursor_fg = userPalette.cursor_text_color;
      red = userPalette.color1;
      green = userPalette.color2;
      yellow = userPalette.color3;
      blue = userPalette.color4;
      magenta = userPalette.color5;
    };

    dark = {
      default = [
        "default.foreground"
        "default.background"
      ];
      title = [
        "default.cursor"
        "default.background"
      ];
      button = [
        "default.foreground"
        "default.background"
      ];
      button-focus = [
        "default.cursor_fg"
        "default.cursor"
      ];
      button-selected = [
        "default.foreground"
        "default.tint"
      ];
      cmdline = [
        "default.cursor_fg"
        "default.cursor"
      ];
      cmdline-button = [
        "default.cursor"
        "default.background"
      ];
      cmdline-border = [
        "default.cursor_fg"
        "default.cursor"
      ];
      dialog = [
        "default.cursor_fg"
        "default.cursor"
      ];
      dialog-button = [
        "default.cursor"
        "default.background"
      ];
      copy-mode = [
        "default.background"
        "default.yellow"
      ];
      copy-mode-alt = [
        "default.yellow"
        "default.background"
      ];
      copy-mode-label = [
        "default.background"
        "default.red"
      ];
      current-capture = [
        "default.foreground"
        "default.background"
      ];
      filter-empty = [
        "default.foreground"
        "default.background"
      ];
      filter-intermediate = [
        "default.background"
        "default.yellow"
      ];
      filter-invalid = [
        "default.background"
        "default.red"
      ];
      filter-valid = [
        "default.background"
        "default.green"
      ];
      filter-menu = [
        "default.foreground"
        "default.background"
      ];
      hex-byte-selected = [
        "default.cursor_fg"
        "default.cursor"
      ];
      hex-byte-unselected = [
        "default.foreground"
        "default.background"
      ];
      hex-field-selected = [
        "default.foreground"
        "default.tint"
      ];
      hex-field-unselected = [
        "default.foreground"
        "default.background"
      ];
      hex-interval-selected = [
        "default.foreground"
        "default.tint"
      ];
      hex-interval-unselected = [
        "default.foreground"
        "default.background"
      ];
      hex-layer-selected = [
        "default.foreground"
        "default.tint"
      ];
      hex-layer-unselected = [
        "default.foreground"
        "default.background"
      ];
      packet-list-cell-focus = [
        "default.cursor_fg"
        "default.magenta"
      ];
      packet-list-cell-selected = [
        "default.foreground"
        "default.tint"
      ];
      packet-list-row-focus = [
        "default.cursor_fg"
        "default.cursor"
      ];
      packet-list-row-selected = [
        "default.foreground"
        "default.tint"
      ];
      packet-struct-focus = [
        "default.cursor_fg"
        "default.cursor"
      ];
      packet-struct-selected = [
        "default.foreground"
        "default.tint"
      ];
      progress-complete = [
        "default.cursor_fg"
        "default.cursor"
      ];
      progress-default = [
        "default.foreground"
        "default.background"
      ];
      progress-spinner = [
        "default.cursor"
        "default.background"
      ];
      spinner = [
        "default.cursor"
        "default.background"
      ];
      stream-client = [
        "default.background"
        "default.red"
      ];
      stream-server = [
        "default.background"
        "default.blue"
      ];
      stream-match = [
        "default.background"
        "default.yellow"
      ];
      stream-search = [
        "default.background"
        "default.foreground"
      ];
    };
  };
in
{
  # symlink termshark configuration files
  xdg.configFile = {
    "termshark" = {
      source = termsharkTheme;
      target = "termshark/themes/default-truecolor.toml";
    };
    "wireshark" = {
      source = ./colorfilters;
      target = "wireshark/colorfilters";
    };
  };

  home.packages = with pkgs; [
    termshark
  ];
}

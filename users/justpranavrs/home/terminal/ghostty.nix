# Ghostty
{ config, lib, ... }:

let
  userTheme = config.user.theme;
  userPalette = userTheme.palette;
in
{
  programs.ghostty = {
    # enable if terminal is set to ghostty package.
    enable = (lib.getName config.user.terminal == "ghostty");
    package = config.user.terminal;

    # custom theme
    themes.justghostty = {
      background = userPalette.background;
      foreground = userPalette.foreground;

      # cursor colors
      cursor-color = userPalette.cursor;
      cursor-text = userPalette.cursor_text_color;

      # selection colors
      selection-background = userPalette.selection_background;
      selection-foreground = userPalette.selection_foreground;

      # palette "0=#b7b5b0" ... "15=#fffdf8"
      palette = builtins.genList (i: "${toString i}=${userPalette."color${toString i}"}") 16;
    };

    settings = {
      theme = "justghostty"; # custom theme

      # font
      font-family = userTheme.font.name;
      font-size = 12;

      adjust-cell-height = "20%";

      # background
      background-opacity = 0.88;

      # window
      window-show-tab-bar = "never";
      window-padding-x = 10;
      window-padding-y = 5;

      # cursor options
      cursor-style-blink = false;
      mouse-hide-while-typing = true;
      confirm-close-surface = false; # whether to ask confirmation to close surface

      # custom keybinds
      keybind = [
        "alt+t=new_tab"
        "alt+n=next_tab"
        "alt+p=previous_tab"
        "alt+q=close_tab"
      ];
    };

    enableZshIntegration = config.home.shell.enableZshIntegration; # whether to enable zsh integration for ghostty
  };
}

# Kitty
{ config, lib, ... }:

let
  userTheme = config.user.theme;
in
{
  programs.kitty = {
    # enable kitty if terminal is set to kitty package.
    enable = (lib.getName config.user.terminal == "kitty");
    package = config.user.terminal;

    # Fonts
    font = lib.mkMerge [
      userTheme.font
      {
        size = 12;
      }
    ];

    # custom keybinds
    keybindings = {
      "alt+t" = "new_tab_with_cwd";
      "alt+n" = "next_tab";
      "alt+p" = "previous_tab";
      "alt+q" = "close_tab";
    };

    # enable kitten diff as difftool for git.
    enableGitIntegration = true;

    # default shell integration mode is "no-rc";
    shellIntegration.enableZshIntegration = config.home.shell.enableZshIntegration;

    # $XDG_CONFIG_HOME/kitty/kitty.conf
    settings = lib.mkMerge [
      userTheme.palette
      {
        # Fonts
        modify_font = "cell_height 120%";

        # No confirmation on closing kitty terminal.
        confirm_os_window_close = "0";

        # Window
        # first value is the vertical(y-axis), second value is horizontal (x-axis).
        window_padding_width = "5 10";
        background_opacity = "0.95";
        # the compositor takes care of rounding the corners
        hide_window_decorations = "yes";

        # Tabs
        tab_bar_min_tabs = "1";
        tab_bar_edge = "top";
        tab_bar_style = "powerline";
        tab_separator = "\" \"";
        inactive_tab_font_style = "normal";
        tab_title_template = "\"{index}:{title}\"";

        # Cursor
        cursor_shape = "beam";
        cursor_beam_thickness = "1";
        cursor_blink_interval = "0";
        # a negative value would mean, the cursor is hidden immediately after starting to type.
        mouse_hide_wait = "-1";

        # Cursor animations
        cursor_trail = "1";
        cursor_trail_decay = "0.1 0.4";
        tab_powerline_style = "round";
      }
    ];
  };
}

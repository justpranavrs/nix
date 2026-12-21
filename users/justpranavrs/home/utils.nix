# Utilities
{
  programs.bat = {
    # modern replacement for cat
    enable = true;

    # $XDG_CONFIG_HOME/bat/config
    config = {
      # Use terminal's theme
      theme = "ansi";

      # Show line numbers and git modifications.
      style = "numbers,changes,header";

      # Use pager only if it doesn't fit the screen
      paging = "auto";
    };
  };

  programs.fastfetch = {
    # about system
    enable = true;

    # $XDG_CONFIG_HOME/fastfetch/config.jsonc
    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/master/doc/json_schema.json";

      # details to show in fastfetch
      modules = [
        "title"
        "separator"
        "os"
        "host"
        "bootmgr"
        "kernel"
        "uptime"
        "packages"
        "display"
        "de"
        "wm"
        "theme"
        "terminal"
        "cpu"
        "gpu"
        "memory"
        "swap"
        "disk"
        "battery"
        "poweradapter"
        "locale"
        "break"
      ];
    };
  };
}

# Utilities
{ config, ... }:

{
  programs = {
    bat = {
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

    eza = {
      enable = true; # modern replacement for ls
      enableZshIntegration = false; # zsh configuration takes care of it
    };

    fastfetch = {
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

    # enable firefox
    firefox.enable = true;

    # shell integrations
    fzf.enable = true; # fuzzy finder
    moor = {
      enable = true; # a modern pager
      options = {
        no-linenumbers = config.programs.bat.enable; # hides moor linenumbers because of "bat" linenumbers too
      };
    };

    nix-index = {
      enable = true;
      enableZshIntegration = true;
    }; # a file database for nixpkgs.

    zoxide.enable = true; # a faster "cd" command
  };
}

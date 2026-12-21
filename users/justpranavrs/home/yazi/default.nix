# Yazi
{ config, ... }:

{
  programs.yazi = {
    # tui file manager
    enable = true;
    enableZshIntegration = config.home.shell.enableZshIntegration;

    # $XDG_CONFIG_HOME/yazi/yazi.toml
    settings = {
      mgr = {
        ratio = [
          1
          4
          5
        ];
        sort_by = "natural";
        sort_dir_first = true;
        linemode = "size_and_mtime";
      };

      preview = {
        max_width = 1200;
        max_height = 1200;
      };
    };

    initLua = ./init.lua;
  };
}

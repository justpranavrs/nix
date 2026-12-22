# User Options
{
  config,
  osConfig,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib) types mkOption;
in
{
  options.user = {
    editor = mkOption {
      type = types.nullOr types.package;
      default = pkgs.vim;
      description = "Default Editor for the user";
    };

    pager = mkOption {
      type = types.nullOr types.package;
      default = pkgs.less;
      description = "Default Pager for the user";
    };

    shell = mkOption {
      type = types.nullOr types.package;
      default = pkgs.bash;
      description = "Login shell package for the user";
    };

    terminal = mkOption {
      type = types.nullOr types.package;
      default = pkgs.alacritty;
      description = "Terminal Emulator for the user";
    };

    theme = mkOption {
      type = types.attrs;
      default = import ./${config.home.username}/theme.nix { inherit pkgs; };
      description = "Theme for user packages and tools";
    };

    windowManager = mkOption {
      type = types.nullOr types.package;
      default = null;
      description = "Default Window Manager for the user";
    };
  };
}

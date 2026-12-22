# User Options
{
  config,
  lib,
  pkgs,
  flake,
  ...
}:

let
  inherit (lib) types mkOption mkEnableOption;
in
{
  options = {
    dotfiles = {
      hotReload = mkEnableOption "hot reload with dotfiles";
      root = mkOption {
        type = types.nonEmptyStr;
        default = "${flake.root}/users/${config.home.username}/home";
        description = "Root directory of Nix Home Manager";
      };
    };

    user = {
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
  };
}

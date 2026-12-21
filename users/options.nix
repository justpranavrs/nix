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
    enableZshIntegration = mkOption {
      type = types.bool;
      default = (lib.getName config.user.shell == "zsh");
      description = "Whether to enable zsh integration for tools";
    };

    shell = mkOption {
      type = types.nullOr types.package;
      default = pkgs.bash;
      description = "Login shell package for the user";
    };

    terminal = mkOption {
      type = types.package;
      default = pkgs.alacritty;
      description = "Terminal Emulator for the user";
    };

    theme = mkOption {
      type = types.attrs;
      default = import ./${config.home.username}/theme.nix { inherit pkgs; };
      description = "Theme for user packages and tools";
    };
  };

  # set the shell for user from system-wide config
  config.user.shell = osConfig.users.users.${config.home.username}.shell;
}

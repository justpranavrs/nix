# Zsh
{ config, lib, ... }:

{
  imports = [
    ./aliases.nix
    ./plugins.nix
    ./zshenv.nix
  ];

  xdg = {
    enable = true; # sets XDG base directories.
    configFile."starship" = {
      # symlink starship.toml
      source = ./starship.toml;
      target = "starship/starship.toml";
    };
  };

  programs = {
    zsh = {
      enable = (lib.getName config.user.shell == "zsh");
      package = config.user.shell;
      autocd = true; # no cd required

      history = {
        path = "${config.xdg.stateHome}/zsh/history"; # path to zsh history
        size = 100000; # history size
        save = 100000;
        share = true; # adds after every command
        ignoreDups = true; # ignore immediate duplicates
        ignoreSpace = true; # ignore prefix spaces
        expireDuplicatesFirst = true; # expires duplicates first
        findNoDups = true; # hides duplicates on search history
      };

      setOptions = [
        "NO_BEEP" # remove beeping sound from terminal
        "NUMERIC_GLOB_SORT" # 10 comes after 9 (1 9 10)
      ];

      # initialize completion
      completionInit = ''
        autoload -Uz compinit
        mkdir -p "${config.xdg.cacheHome}/zsh"
        compinit -d "${config.xdg.cacheHome}/zsh/zcompdump"
      '';

      initContent = ''
        zstyle ':completion:*' menu select
        zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

        ${lib.optionalString config.programs.eza.enable "compdef eza=ls"}

        # Hidden Aliases
        [[ -f ${config.programs.zsh.dotDir}/secrets.zsh ]] && source "${config.programs.zsh.dotDir}/secrets.zsh"
      '';
    };

    # prompt theming for zsh
    starship = {
      enable = true;
      configPath = "${config.xdg.configHome}/${config.xdg.configFile."starship".target}";
    };
  };
}

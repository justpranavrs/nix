# Home Manager
{
  config,
  osConfig,
  pkgs,
  ...
}:

{
  imports = [
    ./packages.nix # user packages
    ./utils.nix # other utilities

    # submodules
    ./git # git
    ./docker # docker
    ./fuzzel # application launcher
    ./neovim # editor
    ./niri # window manager
    ./opencode # ai coding agent
    ./terminal # terminal emulator
    ./termshark # wireshark tui
    ./xkb # keyboard configuration
    ./yazi # terminal file manager
    ./zsh # shell
  ];

  programs.home-manager.enable = true; # install home-manager to $PATH

  # options
  dotfiles.hotReload = true; # reload the dotfiles with out of store symlinks.
  user = with pkgs; {
    editor = neovim-unwrapped; # neovim-unwrapped is needed for lua attribute.
    pager = moor;
    shell = osConfig.users.users.${config.home.username}.shell; # set the shell for user from system-wide config
    terminal = kitty;
    windowManager = niri;
  };
  home.shell.enableZshIntegration = config.programs.zsh.enable;

  home.stateVersion = "26.11"; # state version indicates which default settings are to be used.
}

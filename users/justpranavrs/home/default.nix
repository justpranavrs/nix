# Home Manager
{ config, pkgs, ... }:

{
  imports = [
    ./packages.nix # user packages
    ./utils.nix # other utilities

    # submodules
    ./git # git
    ./docker # docker
    ./fuzzel # application launcher
    ./terminal # terminal emulator
    ./xkb # keyboard configuration
    ./yazi # terminal file manager
  ];

  programs.home-manager.enable = true; # install home-manager to $PATH

  # options
  config.user = with pkgs; {
    editor = neovim;
    pager = moor;
    shell = osConfig.users.users.${config.home.username}.shell; # set the shell for user from system-wide config
    terminal = kitty;
  };
  home.shell.enableZshIntegration = config.programs.zsh.enable;

  home.stateVersion = "26.11"; # state version indicates which default settings are to be used.
}

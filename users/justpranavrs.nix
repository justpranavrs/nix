# Username: justpranavrs
{ pkgs, ... }:

{
  users.users.justpranavrs = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker"
    ];
    shell = pkgs.zsh; # default shell set to zsh
    packages = with pkgs; [
      # VCS
      git
      github-cli
      lazygit

      # Utilities
      gcc
      glib
      lazydocker
      firefox # browser
      yazi # file manager
      fuzzel
      stow # symlink manager
      gnumake # make tools
      fastfetch # about system

      # clipboard
      wl-clipboard
      cliphist

      # Shell
      zsh
      zoxide # a faster "cd" command
      starship # prompt theming for zsh
      bat # modern replacement for cat
      eza # modern replacement for ls
      ripgrep # modern replacement for grep
      fzf # fuzzy finder
      fd # alternative to find
      btop # monitor of resources
      moor # pager

      ghostty # terminal emulator

      # Editor
      vim
      neovim
      tree-sitter

      # Languages
      go
      gotools # tools for go
      golangci-lint # golang linter
      gopls # go language server

      lua-language-server # lua language server
      stylua # lua formatter

      python3 # python
      ruff # formatter for python
      pyright # python language server

      cargo # rust package manager
      clippy # rust linter
      rustc # rust compilter
      rust-analyzer # rust language server
      rustfmt # rust formatter

      dockerfmt # formatter for docker

      typescript # typescript
      nodejs # node and npm
      pnpm # pnpm
      prettierd # code formatter in daemon
      eslint_d # code linter in daemon

      nixfmt # formatter for nix
      taplo # toml formatter in rust
      shfmt # formatter for shell script
    ];
  };
}

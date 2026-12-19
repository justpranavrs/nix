# Username: justpranavrs
{ pkgs, ... }:

{
  users.users."justpranavrs" = {
    isNormalUser = true;
    extraGroups = [
      "wheel" # sudo access
      "networkmanager" # view, modify and control networks
      "docker" # access to docker daemon
      "audio" # for realtime scheduling

      "wireshark" # custom group for access to wireshark programs
    ];
    shell = pkgs.zsh; # default shell set to zsh
    packages = with pkgs; [
      # VCS
      git
      github-cli
      lazygit

      # Docker
      lazydocker
      dockerfmt # formatter for docker

      # Utilities
      gcc
      glib
      gnumake # make tools

      firefox # browser
      yazi # file manager
      fuzzel # app launcher
      stow # symlink manager
      fastfetch # about system
      quickshell # a toolkit for desktop utilities

      opencode # open source coding agent

      # clipboard
      wl-clipboard
      cliphist

      # networking
      traceroute # tracks the routes of packets over network
      tcpdump # packet sniffer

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

      # Terminal
      kitty # terminal emulator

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
      ruff # linter and formatter for python
      pyright # python language server

      cargo # rust package manager
      clippy # rust linter
      rustc # rust compiler
      rust-analyzer # rust language server
      rustfmt # rust formatter

      typescript # typescript
      nodejs # node and npm
      pnpm # pnpm
      prettierd # code formatter in daemon
      eslint_d # code linter in daemon
      markdownlint-cli2 # code linter for markdown

      qt6.qtdeclarative # provides formatter and linter for qml
      qt6.qtlanguageserver # language server for qml

      nixfmt # formatter for nix
      taplo # toml formatter in rust
      shfmt # formatter for shell script
    ];
  };
}

# User Packages
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # clipboard
    wl-clipboard
    cliphist

    # networking
    traceroute # tracks the routes of packets over network
    tcpdump # packet sniffer
    bind.dnsutils # client side DNS utilities

    # other utilities
    gcc
    glib
    gnumake # make tools

    stow # symlink manager
    quickshell # a toolkit for desktop utilities

    opencode # open source coding agent

    # Shell
    ripgrep # modern replacement for grep
    fd # alternative to find
    btop # monitor of resources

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
}

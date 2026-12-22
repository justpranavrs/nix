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

    # Languages
    go
    gotools # tools for go
    golangci-lint # golang linter

    python3 # python
    ruff # linter and formatter for python

    cargo # rust package manager
    clippy # rust linter
    rustc # rust compiler

    typescript # typescript
    nodejs # node and npm
    pnpm # pnpm
  ];
}

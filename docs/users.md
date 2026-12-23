# Users

## justpranavrs

**Groups**: `wheel`, `networkmanager`, `docker` and `audio`.

- It is a account for a human, so `isNormalUser` is set to true.
- `Nix Home Manager` is used for user-wide configurations.
  - bat
  - docker
    - lazydocker
  - fastfetch
  - firefox
  - fuzzel
  - git
    - gh
    - git
    - lazygit
  - neovim
  - niri
  - opencode
  - quickshell
  - terminal
    - ghostty
    - kitty
  - termshark
  - xkb
  - yazi
  - zsh

> Initially, it was not used to replicate it across other distros, but soon realisation hit that some variables were shared across them.
> A hybrid approach is taken currently. Some of the configurations still remain as native dotfiles.

- A separate [`dotfiles`](https://github.com/justpranavrs/dotfiles) repository is maintained. It is to reproduce configurations across other Linux Distributions without the NixOS Home Manager.

# Neovim
{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.neovim = {
    enable = (lib.hasPrefix "neovim" (lib.getName config.user.editor));
    package = config.user.editor;

    viAlias = true; # vi is aliased to nvim
    vimAlias = true; # vim is aliased to nvim
    vimdiffAlias = true; # vimDiff is aliased to "nvim -d"

    # plugins installed for neovim
    plugins = with pkgs.vimPlugins; [
      conform-nvim
      gitsigns-nvim
      nvim-lint
      nvim-lspconfig
      nvim-treesitter
      opencode-nvim
      persistence-nvim
      render-markdown-nvim
      snacks-nvim
    ];

    # packages to be accessed by nvim
    extraPackages = with pkgs; [
      # Go
      go
      gopls
      gotools
      golangci-lint

      # Rust
      cargo
      rustc
      rust-analyzer
      rustfmt
      clippy
      gcc

      # Lua
      lua-language-server
      stylua

      # Python
      pyright
      ruff

      # Web
      nodejs
      typescript
      prettierd
      eslint_d

      markdownlint-cli2 # markdown
      nixfmt # nix
      shfmt # shell
      taplo # toml
      qt6.qtdeclarative # qmlformat

      # Search
      ripgrep
      fd

      # Git
      git
      gh
      lazygit

      # Docker
      lazydocker
      dockerfmt # formatter for docker

      # AI
      opencode
    ];

    # $XDG_CONFIG_HOME/nvim/init.lua
    initLua = ''
      require("config")
      require("plugins")
      require("tools")
    '';
  };

  # symlink to $XDG_CONFIG_HOME
  xdg.configFile = {
    "nvim-modules" = {
      source =
        if config.dotfiles.hotReload then
          config.lib.file.mkOutOfStoreSymlink "${config.dotfiles.root}/neovim/lua"
        else
          ./lua;
      target = "nvim/lua";
    };
    "nvim-lsp" = {
      source =
        if config.dotfiles.hotReload then
          config.lib.file.mkOutOfStoreSymlink "${config.dotfiles.root}/neovim/lsp"
        else
          ./lsp;
      target = "nvim/lsp";
    };
  };
}

-- ~/.config/nvim/lua/plugins/init.lua
--
-- Plugins using Neovim's built-in plugin manager.

vim.pack.add({
	{ src = "https://github.com/stevearc/conform.nvim" }, -- formatter
	{ src = "https://github.com/lewis6991/gitsigns.nvim" }, -- git
	{ src = "https://github.com/mfussenegger/nvim-lint" }, -- linter
	{ src = "https://github.com/neovim/nvim-lspconfig" }, -- lsp
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" }, -- treesitter
	{ src = "https://github.com/nickjvandyke/opencode.nvim" }, -- opencode
	{ src = "https://github.com/folke/persistence.nvim" }, -- persistent sessions
	{ src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" }, -- markdown preview
	{ src = "https://github.com/folke/snacks.nvim" }, -- snacks
})

require("plugins.format")
require("plugins.git")
require("plugins.lint")
require("plugins.lsp")
require("plugins.markdown")
require("plugins.opencode")
require("plugins.persistence")
require("plugins.snacks-nvim")
require("plugins.treesitter")

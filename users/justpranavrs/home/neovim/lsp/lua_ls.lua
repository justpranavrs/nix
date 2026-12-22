-- ~/.config/nvim/lsp/lua_ls.lua
--
-- LSP configuration override from "nvim-lspconfig" plugin to enable "VIMRUNTIME"
-- which enables the language server to understand "nvim" lua syntax.

return {
	settings = {
		Lua = {
			checkThirdParty = false,
			workspace = { library = { vim.env.VIMRUNTIME } },
		},
	},
}

-- ~/.config/nvim/lua/plugins/snacks-nvim/lsp.lua

-- Declarations
vim.keymap.set("n", "grd", function()
	Snacks.picker.lsp_declarations()
end, { desc = "LSP declarations" })

-- Document Symbols
vim.keymap.set("n", "gro", function()
	Snacks.picker.lsp_symbols()
end, { desc = "LSP document symbols" })

-- Implementations
vim.keymap.set("n", "gri", function()
	Snacks.picker.lsp_implementations()
end, { desc = "LSP implementations" })

-- References
vim.keymap.set("n", "grr", function()
	Snacks.picker.lsp_references()
end, { desc = "LSP references" })

-- Type Definitions
vim.keymap.set("n", "grt", function()
	Snacks.picker.lsp_type_definitions()
end, { desc = "LSP type definitions" })

-- Workspace Symbols
vim.keymap.set("n", "grw", function()
	Snacks.picker.lsp_workspace_symbols()
end, { desc = "LSP workspace symbols" })

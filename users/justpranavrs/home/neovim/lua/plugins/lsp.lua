-- ~/.config/nvim/lua/plugins/lsp.lua

-- Enable LSPs
-- https://github.com/neovim/nvim-lspconfig
vim.lsp.enable({ "gopls", "lua_ls", "rust_analyzer", "tsc", "pyright" })

local group = vim.api.nvim_create_augroup("lsp", { clear = true })

-- Get automatic completion suggestions from LSP without hitting keybinds.
vim.api.nvim_create_autocmd("LspAttach", {
	group = group,
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end

		if client and client:supports_method("textDocument/inlineCompletion") then
			vim.lsp.inline_completion.enable(true, { bufnr = ev.buf, client_id = client.id })
		end
	end,
	desc = "LSP automatic completion without hitting keybinds",
})

local map = vim.keymap.set

-- Autocompletion will be disabled when all characters before the cursor is empty in the current line.
local function autocomplete()
	return vim.fn.pumvisible() == 1 and vim.fn.getline("."):sub(1, vim.fn.col(".") - 1):match("%S") ~= nil
end

map("i", "<Tab>", function()
	return autocomplete() and "<C-n>" or "<Tab>"
end, { desc = "Next completion item", expr = true })

map("i", "<S-Tab>", function()
	return autocomplete() and "<C-p>" or "<S-Tab>"
end, { desc = "Previous completion item", expr = true })

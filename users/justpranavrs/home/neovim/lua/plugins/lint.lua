-- ~/.config/nvim/lua/plugins/lint.lua

local group = vim.api.nvim_create_augroup("nvim_lint", { clear = true })
local lint = require("lint")

-- After reading or writing the buffer.
vim.api.nvim_create_autocmd({ "FileType", "BufWritePost" }, {
	group = group,
	callback = function()
		if vim.bo.modifiable then
			lint.try_lint()
		end
	end,
})

-- After changing text in the buffer.
vim.api.nvim_create_autocmd({ "TextChanged", "InsertLeave" }, {
	group = group,
	callback = function()
		if vim.bo.modifiable then
			lint.try_lint(nil, { filter = "stdin" })
		end
	end,
})

-- Setup the linters by filetypes.
lint.linters_by_ft = {
	go = { "golangcilint" },
	python = { "ruff" },
	rust = { "clippy" },

	javascript = { "eslint_d" },
	typescript = { "eslint_d" },
	javascriptreact = { "eslint_d" },
	typescriptreact = { "eslint_d" },

	markdown = { "markdownlint-cli2" },
}

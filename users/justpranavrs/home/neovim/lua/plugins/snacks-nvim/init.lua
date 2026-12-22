-- ~/.config/nvim/lua/plugins/snacks-nvim/init.lua

require("snacks").setup(
	vim.tbl_deep_extend(
		"error",
		{},
		require("plugins.snacks-nvim.dashboard"),
		require("plugins.snacks-nvim.explorer"),
		require("plugins.snacks-nvim.gh"),
		require("plugins.snacks-nvim.input"),
		require("plugins.snacks-nvim.lazygit"),
		require("plugins.snacks-nvim.notifier"),
		require("plugins.snacks-nvim.picker"),
		require("plugins.snacks-nvim.terminal")
	)
)

-- Setup clipboard using Snacks.picker().
require("plugins.snacks-nvim.clipboard")

-- Setup lazydocker using Snacks.terminal().
require("plugins.snacks-nvim.lazydocker")

-- Setup keybinds for lsp using Snack.picker().
require("plugins.snacks-nvim.lsp")

-- Keybinds
vim.keymap.set("n", "<Leader>fk", function()
	Snacks.picker.keymaps()
end, { desc = "Keymaps" })

vim.keymap.set("n", "<Leader>rf", function()
	Snacks.rename.rename_file()
end, { desc = "Rename current file" })

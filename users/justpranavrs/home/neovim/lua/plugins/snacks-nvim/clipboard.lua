-- ~/.config/nvim/lua/plugins/snacks-nvim/clipboard.lua

vim.keymap.set("n", "<Leader>ch", function()
	Snacks.picker.cliphist()
end, { desc = "Open clipboard history" })

-- ~/.config/nvim/lua/plugins/snacks-nvim/terminal.lua

vim.keymap.set({ "n", "t" }, "<C-/>", function()
	Snacks.terminal.toggle()
end, { desc = "Toggle Terminal" })

--- @type snacks.Config
return {
	terminal = { win = { style = "terminal" } },
}

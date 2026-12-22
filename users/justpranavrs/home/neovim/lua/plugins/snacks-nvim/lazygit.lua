-- ~/.config/nvim/lua/plugins/snacks-nvim/lazygit.lua

vim.keymap.set("n", "<Leader>gg", function()
	Snacks.lazygit()
end, { desc = "Launch lazygit", silent = true })

--- @type snacks.Config
return {
	lazygit = {
		configure = false,
	},
}

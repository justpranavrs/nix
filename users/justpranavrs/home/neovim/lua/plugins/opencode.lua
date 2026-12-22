-- ~/.config/nvim/lua/plugins/opencode.lua

-- command for opencode
local cmd = "opencode"
local terminal_opts = {
	win = {
		position = "right",
		width = 0.45,
		enter = false,
	},
}

---@type opencode.Opts
vim.g.opencode_opts = {
	server = {
		start = function()
			require("snacks.terminal").open(cmd, terminal_opts)
		end,
	},
}

-- Automatically show the terminal when opencode session starts executing
vim.api.nvim_create_autocmd("User", {
	pattern = { "OpencodeEvent:session.execution.started" },
	callback = function()
		local win = require("snacks.terminal").get(cmd, { create = false })
		if win then
			win:show()
		end
	end,
})

-- Keybinds
local map = vim.keymap.set

map({ "n", "x" }, "<Leader>oa", function()
	require("opencode").ask()
end, { desc = "Opencode ask" })

map({ "n", "x" }, "<Leader>oi", function()
	require("opencode").ask("@this: ")
end, { desc = "Opencode input" })

map({ "n", "x" }, "<Leader>os", function()
	require("opencode").select()
end, { desc = "Opencode select" })

vim.keymap.set({ "n", "t" }, "<C-.>", function()
	require("snacks.terminal").toggle(cmd, terminal_opts)
end, { desc = "OpenCode Terminal" })

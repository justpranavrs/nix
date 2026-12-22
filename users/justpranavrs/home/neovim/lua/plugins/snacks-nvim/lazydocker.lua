-- ~/.config/nvim/lua/plugins/snacks-nvim/lazydocker.lua

vim.keymap.set("n", "<Leader>dd", function()
	local root = vim.fs.root(0, {
		"compose.yaml",
		"compose.yml",
		"docker-compose.yaml",
		"docker-compose.yml",
	}) or vim.fn.getcwd()

	Snacks.terminal.toggle("lazydocker", {
		cwd = root,
		win = {
			position = "float",
			width = 0.9,
			height = 0.9,
			border = "rounded",
			keys = {
				term_normal = false,
			},
		},
	})
end, { desc = "Launch lazydocker" })

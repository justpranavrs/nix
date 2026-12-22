-- ~/.config/nvim/lua/plugins/snacks-nvim/explorer.lua

-- Open file explorer
vim.keymap.set("n", "<Leader>e", function()
	Snacks.explorer()
end, { desc = "Open file explorer", silent = true })

--- @type snacks.Config
return {
	explorer = {
		replace_netrw = true,
		trash = true,
	},
	picker = {
		sources = {
			explorer = {
				layout = {
					preset = "sidebar",
					preview = "main",
				},
				preview = function(ctx)
					local path = Snacks.picker.util.path(ctx.item)
					local stat = path and (vim.uv or vim.loop).fs_stat(path)
					if stat and stat.type == "file" and stat.size == 0 then
						ctx.preview:scratch()
						return
					end
					return Snacks.picker.preview.file(ctx)
				end,
				auto_close = true,

				-- Git
				git_status = true,
				git_status_open = true,
				git_untracked = true,
			},
		},
	},
}

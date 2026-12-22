-- ~/.config/nvim/lua/plugins/snacks-nvim/dashboard.lua

-- Initialize variables.
local git_init = Snacks.git.get_root() ~= nil
local has_gh = vim.fn.executable("gh") == 1

--- @type snacks.Config
return {
	dashboard = {
		width = 100,
		preset = {
			keys = {
				{
					icon = " ",
					key = "f",
					desc = "Find file",
					action = function()
						Snacks.picker.files({ layout = { layout = { width = 0.85 }, preset = "default" } })
					end,
				},
				{ icon = " ", key = "n", desc = "New file", action = ":ene | startinsert" },
				{
					icon = " ",
					key = "r",
					desc = "Restore last session",
					action = function()
						require("persistence").load()
					end,
				},
				{
					icon = "🖫 ",
					key = "s",
					desc = "Select a session",
					action = function()
						require("persistence").select()
					end,
				},
				{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
			},
		},
		sections = {
			{ section = "header" },
			function()
				return {
					{
						icon = " ",
						desc = "Browse Repo",
						padding = 1,
						key = "b",
						action = function()
							Snacks.gitbrowse()
						end,
						enabled = git_init,
					},
					{
						icon = " ",
						desc = "Open PRs",
						key = "p",
						action = function()
							Snacks.picker.gh_pr({ layout = { preset = "default" } })
						end,
						enabled = git_init and has_gh,
					},
					{
						icon = "⊙ ",
						key = "i",
						desc = "Open Issues",
						padding = 1,
						action = function()
							Snacks.picker.gh_issue({ layout = { preset = "default" } })
						end,
						enabled = git_init and has_gh,
					},
					{
						icon = " ",
						title = "Projects",
						section = "projects",
						indent = 2,
						padding = 1,
						enabled = not git_init,
					},
					{
						icon = " ",
						title = "Recent Files",
						section = "recent_files",
						indent = 2,
						padding = 1,
						enabled = not git_init,
					},
				}
			end,
			{ icon = "◔ ", title = "Quick Actions", section = "keys", indent = 2, padding = 1 },
		},
	},
}

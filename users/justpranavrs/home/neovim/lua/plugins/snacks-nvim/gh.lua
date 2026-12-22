-- ~/.config/nvim/lua/plugins/snacks-nvim/gh.lua

local gh_events = {
	{
		label = "Open PRs",
		action = function()
			Snacks.gh.pr()
		end,
	},
	{
		label = "Open Issues",
		action = function()
			Snacks.gh.issue()
		end,
	},
	{
		label = "Browse",
		action = function()
			Snacks.gitbrowse()
		end,
	},
	{
		label = "Copy URL",
		action = function()
			Snacks.gitbrowse({
				open = function(url)
					vim.fn.setreg("+", url)
					Snacks.notify("Copied URL to clipboard")
				end,
				notify = false,
			})
		end,
	},
}

-- Github quick actions picker.
vim.keymap.set({ "n", "v" }, "<Leader>hh", function()
	vim.ui.select(gh_events, {
		prompt = " Github",
		format_item = function(item)
			return item.label
		end,
	}, function(choice)
		if choice then
			choice.action()
		end
	end)
end, { desc = "Github quick actions" })

--- @type snacks.Config
return {
	gitbrowse = { notify = true },
}

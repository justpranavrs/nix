-- ~/.config/nvim/lua/plugins/git.lua

-- Setup Gitsigns
require("gitsigns").setup({
	-- Signs
	signs = {
		add = { text = "+" },
		change = { text = "~" },
		delete = { text = "-" },
		topdelete = { text = "-" },
		changedelete = { text = "~" },
		untracked = { text = "?" },
	},
	signs_staged = {
		add = { text = "+" },
		change = { text = "~" },
		delete = { text = "-" },
		topdelete = { text = "-" },
		changedelete = { text = "~" },
		untracked = { text = "?" },
	},

	-- Color on lines
	numhl = true,

	-- Blame
	current_line_blame = true,
	current_line_blame_opts = {
		delay = 0,
	},

	-- Watch .git/ directory
	watch_gitdir = {
		follow_files = true,
	},

	-- Keybinds only when gitsigns is enabled
	on_attach = function(bufnr)
		local gs = require("gitsigns")

		local function map(mode, l, r, opts)
			opts = opts or {}
			opts.buffer = bufnr
			vim.keymap.set(mode, l, r, opts)
		end

		-- Diff
		map("n", "<Leader>gd", function()
			if vim.wo.diff then
				for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
					local buf = vim.api.nvim_win_get_buf(win)
					if vim.api.nvim_buf_get_name(buf):match("^gitsigns://") then
						vim.api.nvim_win_close(win, false)
					end
				end
			else
				gs.diffthis()
			end
		end, { desc = "Toggle git diff" })

		-- Navigation
		map("n", "]c", function()
			if vim.wo.diff then
				vim.cmd.normal({ "]c", bang = true })
			else
				gs.nav_hunk("next")
			end
		end)

		map("n", "[c", function()
			if vim.wo.diff then
				vim.cmd.normal({ "[c", bang = true })
			else
				gs.nav_hunk("prev")
			end
		end)

		-- Hunks
		-- Normal mode
		map("n", "<Leader>gs", gs.stage_hunk, { desc = "Stage hunk" })
		map("n", "<Leader>gr", gs.reset_hunk, { desc = "Reset hunk" })
		map("n", "<Leader>gp", gs.preview_hunk_inline, { desc = "Preview hunk" })

		-- Visual mode
		map("v", "<Leader>gs", function()
			gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { desc = "Stage hunk" })

		map("v", "<Leader>gr", function()
			gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { desc = "Reset hunk" })

		-- Blame
		map("n", "<Leader>gb", gs.toggle_current_line_blame, { desc = "Toggle inline blame" })
	end,
})

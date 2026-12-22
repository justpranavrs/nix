-- ~/.config/nvim/lua/config/diagnostics.lua

-- Update time for the "CursorHold" event.
vim.opt.updatetime = 250

local group = vim.api.nvim_create_augroup("diagnostic_float", { clear = true })

-- When the cursor is on the line, the diagnostic auto opens.
vim.api.nvim_create_autocmd("CursorHold", {
	group = group,
	callback = function()
		-- If the current window is floating on another window, then return
		if vim.api.nvim_win_get_config(0).relative ~= "" then
			return
		end
		vim.diagnostic.open_float(nil, {
			focus = false,
			scope = "line",
			close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
		})
	end,
})

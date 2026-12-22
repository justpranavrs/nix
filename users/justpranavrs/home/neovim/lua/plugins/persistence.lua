-- ~/.config/nvim/lua/plugins/persistence.lua

local persistence = require("persistence")
persistence.setup()

local map = vim.keymap.set

-- Checks if the buffer is modified and opens if it has been modified.
-- Returns true on modified buffer.
local function open_modified_buffer(buf)
	if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].modified and vim.bo[buf].buftype == "" then
		local window = vim.fn.bufwinid(buf) -- try to get the window if the buffer is already open
		if window ~= -1 then
			vim.api.nvim_set_current_win(window)
		else
			vim.api.nvim_set_current_buf(buf)
		end
		Snacks.notify.warn("Unsaved changes in the editor, switching to that buffer.")
		return true
	end
	return false
end

-- Checks all buffers and cleanly notifies instead of returning error.
-- It returns true if there is an modified buffer.
local function check_modified_buffers()
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if open_modified_buffer(buf) then
			return true
		end
	end
	return false
end

-- Keybinds
map("n", "<Leader>qq", function()
	if not check_modified_buffers() then
		vim.cmd("qa")
	end
end, { desc = "Quit all" })

map("n", "<Leader>qr", function()
	if not check_modified_buffers() then
		vim.cmd("restart")
	end
end, { desc = "Restart the editor" })

-- Delete all the buffers, except the current one.
map("n", "<Leader>qo", function()
	local current_buf = vim.api.nvim_get_current_buf()
	local has_opened = false -- if a modified buffer was open
	local count = 0 -- count of the number of buffers removed.

	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if buf ~= current_buf and vim.bo[buf].buflisted then
			if vim.bo[buf].modified and not has_opened then
				open_modified_buffer(buf)
				has_opened = true
			elseif not vim.bo[buf].modified then
				vim.api.nvim_buf_delete(buf, {})
				count = count + 1
			end
		end
	end
	Snacks.notify.info(string.format("Cleaned up the session. Removed %d buffer(s).", count))
end, { desc = "Cleanup session" })

-- Opens a Selection screen to select from the list of available sessions.
map("n", "<Leader>qs", function()
	if not check_modified_buffers() then
		persistence.select()
	end
end, { desc = "Select a session" })

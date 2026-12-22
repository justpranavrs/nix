-- ~/.config/nvim/lua/config/statusline.lua

-- Set the statusline
vim.opt.statusline = "%{%v:lua.get_statusline()%}"

-- Map each mode to its name
local modes = {
	["n"] = "NORMAL",
	["i"] = "INSERT",
	["v"] = "VISUAL",
	["V"] = "VISUAL",
	["\22"] = "VISUAL",
	["R"] = "REPLACE",
	["s"] = "SELECT",
	["S"] = "SELECT",
	["\19"] = "SELECT",
	["c"] = "COMMAND",
	["t"] = "TERMINAL",
}

-- Get the current mode
local function get_mode()
	-- Get the first character of the mode.
	local mode = vim.api.nvim_get_mode().mode:sub(1, 1)

	local status_mode = modes[mode] or "NORMAL"
	return "%#StatusMode# " .. status_mode .. " %#StatusSeparator# "
end

-- Retrieve the content of the statusline
_G.get_statusline = function()
	-- Get the current buffer to get the name
	local buf = vim.api.nvim_get_current_buf()
	if vim.bo.buftype ~= "" then
		return get_mode()
	end

	-- Retrieve the path of the file. (absolute path)
	local name = vim.api.nvim_buf_get_name(buf)
	if name == "" then
		return get_mode()
	end

	local status = vim.b.gitsigns_status_dict

	-- If not located in a git repository.
	if status == nil or status.head == "" or status.root == "" then
		return get_mode() .. vim.fn.fnamemodify(name, ":~")
	end

	-- If located in a git repository
	local head = "%#StatusHead#" .. status.head
	local rel_path = "%#StatusPath#:" .. name:sub(#status.root + 2)

	local added, changed, removed = status.added or 0, status.changed or 0, status.removed or 0
	local diff = "("
		.. "%#Added#+"
		.. added
		.. " %#Removed#-"
		.. removed
		.. " %#Changed#~"
		.. changed
		.. "%#StatusHead#)"

	-- If changes made to the file
	if added + changed + removed > 0 then
		return get_mode() .. head .. diff .. rel_path
	end
	-- If no changes made to the file.
	return get_mode() .. head .. rel_path
end

-- Update the statusline when "GitSignsUpdate" refreshes the buffer's "gitsigns_status_dict".
vim.api.nvim_create_autocmd("User", {
	group = vim.api.nvim_create_augroup("statusline", { clear = true }),
	pattern = "GitSignsUpdate",
	desc = "Refresh statusline when gitsigns updates",
	callback = function()
		vim.cmd.redrawstatus()
	end,
})

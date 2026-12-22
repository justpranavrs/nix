-- ~/.config/nvim/lua/config/theme.lua

local group = vim.api.nvim_create_augroup("theme", { clear = true })

-- Set the "diff" colors from "vimdiff".
local function set_diff_hl()
	vim.api.nvim_set_hl(0, "DiffAdd", { bg = "#1c3329" })
	vim.api.nvim_set_hl(0, "DiffChange", { bg = "#1d283a" })
	vim.api.nvim_set_hl(0, "DiffText", { bg = "#2d4469", bold = true })
	vim.api.nvim_set_hl(0, "DiffDelete", { fg = "#5c3338", bg = "#2b1a1d" })
end

set_diff_hl() -- call the function initially at startup.

-- ":colorscheme" command cannot override "diff" colors.
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_diff_hl })

-- Set the colors for the statusline
local function set_statusline_hl()
	-- Set the background of statusline.
	local statusline_bg = "#262626"
	local mode_bg = "#3c3c3c"

	-- Set the background of the statusline.
	vim.api.nvim_set_hl(0, "StatusLine", { bg = statusline_bg })

	-- Set the colors of mode, separator, branch and relative path.
	vim.api.nvim_set_hl(0, "StatusMode", { bg = mode_bg, bold = true })
	vim.api.nvim_set_hl(0, "StatusSeparator", { fg = mode_bg, bg = statusline_bg })
	vim.api.nvim_set_hl(0, "StatusHead", { fg = "#c678dd", bg = statusline_bg, bold = true })
	vim.api.nvim_set_hl(0, "StatusPath", { fg = "#e5c07b", bg = statusline_bg })
end

set_statusline_hl() -- Call the function initially at startup
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_statusline_hl })

-- Set the colors for the picker
local function set_picker_hl()
	-- Set the color of the directory to be normal so that "cursorline" does not overlap with it.
	vim.api.nvim_set_hl(0, "SnacksPickerDir", { link = "Normal" })
end

set_picker_hl() -- Call the function initially at startup
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_picker_hl })

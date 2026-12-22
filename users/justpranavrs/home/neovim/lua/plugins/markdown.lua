-- ~/.config/nvim/lua/plugins/markdown.lua

local markdown = require("render-markdown")
markdown.setup({})

-- Keybinds
local map = vim.keymap.set

map("n", "<Leader>mm", function()
	markdown.toggle()
end, { desc = "Toggle markdown preview" })

map("n", "<Leader>mp", function()
	markdown.preview()
end, { desc = "Preview markdown in a split window" })

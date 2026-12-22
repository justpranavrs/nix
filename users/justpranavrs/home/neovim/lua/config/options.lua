-- ~/.config/nvim/lua/config/options.lua

-- UI
vim.opt.number = true -- show line numbers
vim.opt.relativenumber = true -- relative line number for jump motions
vim.opt.cursorline = true -- highlight the current line
vim.opt.signcolumn = "yes"
vim.opt.laststatus = 3
vim.opt.cmdheight = 0

-- Persistence
vim.opt.undofile = true -- keep undo history across sessions
vim.opt.clipboard = "unnamedplus" -- sync with OS clipboard

-- Tab
vim.opt.tabstop = 2 -- set "\t" tab width
vim.opt.shiftwidth = 2 -- indentation width
vim.opt.softtabstop = 2 -- set "tab" key width
vim.opt.expandtab = true -- use spaces instead of tabs

-- Completion
vim.opt.autocomplete = true
vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.opt.complete:append("o") -- adds omnifunc to auto completion
vim.opt.pumblend = 15

-- Folding
vim.opt.foldlevelstart = 99

-- Scroll
vim.opt.scrolloff = 10

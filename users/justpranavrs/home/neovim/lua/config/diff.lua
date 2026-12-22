-- ~/.config/nvim/lua/config/diff.lua

-- Replace "----" in deleted lines
vim.opt.fillchars:append({ diff = " " })

-- Use Algorithm "histogram" matching my "git" config.
vim.opt.diffopt:append({ "internal", "algorithm:histogram" })

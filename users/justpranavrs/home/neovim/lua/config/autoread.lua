-- ~/.config/nvim/lua/config/autoread.lua

vim.opt.autoread = true -- updates the buffer automatically without asking to load

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
	group = vim.api.nvim_create_augroup("autoread", { clear = true }),
	pattern = "*",
	command = "checktime",
})

-- ~/.config/nvim/lua/tools/replace.lua
--
-- This tool helps in replacing text across the entire directory. It works
-- with "snacks-nvim" which provides the picker with "grep". Using Ctrl+Q on
-- the picker puts it in a quickfix list. The quickfix list is then used to
-- replace string across the repository. To replace selective strings, either
-- select them selectively in the picker or delete them before replacing in quickfix list.

-- Function to replace with quickfix list.
local replace_with_quickfix = function()
	Snacks.input({ prompt = "Replace: " }, function(replace)
		if not replace then
			return
		end -- omit the cancelled input

		local qflist = vim.fn.getqflist() -- get the quickfix list
		for i = #qflist, 1, -1 do -- iterate in reverse so that earlier edits don't shift cols or rows.
			local item = qflist[i]
			-- check if the quickfix item is valid
			if
				item.valid == 1
				and item.bufnr > 0
				and item.lnum > 0
				and item.col > 0
				and item.end_lnum > 0
				and item.end_col > 0
			then
				vim.fn.bufload(item.bufnr)

				local lines = vim.split(replace, "\n", { plain = true })
				local ok, err = pcall(
					vim.api.nvim_buf_set_text,
					item.bufnr,
					item.lnum - 1,
					item.col - 1,
					item.end_lnum - 1,
					item.end_col - 1,
					lines
				)

				if not ok then
					local name = vim.api.nvim_buf_get_name(item.bufnr)
					Snacks.notify.warn(
						string.format("Replace failed: (File: %s, Line: %d, Error: %s)", name, item.lnum, err)
					)
				end
			end
		end
		vim.cmd.cclose()
	end)
end

-- Maps the keybind only to filetype "qf".
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("qf_replace", { clear = true }),
	pattern = "qf",
	callback = function(event)
		vim.keymap.set("n", "r", function()
			replace_with_quickfix()
		end, { buffer = event.buf, desc = "Replace text in Quickfix" })
	end,
})

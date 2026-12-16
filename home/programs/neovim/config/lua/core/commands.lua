vim.opt.undofile = true
vim.cmd("syntax enable")
vim.cmd.nohlsearch()

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "json", "markdown", "http" },
	callback = function()
		vim.g.vim_json_syntax_conceal = 0
	end,
})
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, { command = "checktime" })

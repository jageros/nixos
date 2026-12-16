require("lspsaga").setup({
	ui = {
		border = vim.o.winborder,
		code_action = "",
	},
	symbol_in_winbar = {
		enable = false,
	},
	outline = {
		win_position = "right",
		win_width = 36,
		auto_preview = true,
		keys = { toggle_or_jump = "o", jump = "<CR>", quit = "q" },
	},
})

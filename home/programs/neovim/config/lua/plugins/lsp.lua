return {
	"neovim/nvim-lspconfig",
	"williamboman/mason.nvim",
	"williamboman/mason-lspconfig.nvim",
	"ray-x/go.nvim",
	{ "ray-x/guihua.lua", build = "cd lua/fzy && make" },
	{ "folke/trouble.nvim", cmd = "Trouble", opts = {} },
	{
		"nvimdev/lspsaga.nvim",
		event = "LspAttach",
		cmd = "Lspsaga",
		main = "lspsaga",
		opts = {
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
		},
	},
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "VeryLazy",
		main = "tiny-inline-diagnostic",
		opts = {
			preset = "ghost",
			hi = {
				error = "DiagnosticError",
				warn = "DiagnosticWarn",
				info = "DiagnosticInfo",
				hint = "DiagnosticHint",
				arrow = "NonText",
				background = "CursorLine",
				mixing_color = "None",
			},
			options = {
				show_source = true,
				use_icons_from_diagnostic = false,
				add_messages = true,
				throttle = 20,
				softwrap = 15,
				multiple_diag_under_cursor = true,
				multilines = true,
				show_all_diags_on_cursorline = false,
				enable_on_insert = false,
				overflow = {
					mode = "wrap",
				},
				break_line = {
					enabled = true,
					after = 30,
				},
				virt_texts = {
					priority = 2048,
				},
				severity = {
					vim.diagnostic.severity.ERROR,
					vim.diagnostic.severity.WARN,
					vim.diagnostic.severity.INFO,
					vim.diagnostic.severity.HINT,
				},
			},
		},
	},
}

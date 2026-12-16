local blend = require("darcula").blend

require("blink.cmp").setup({
	-- Fcitx5 owns Ctrl+Space on the Niri desktop.
	keymap = {
		preset = "default",
		["<C-space>"] = false,
		["<F7>"] = { "show", "show_documentation", "hide_documentation" },
	},
	enabled = function()
		return vim.api.nvim_get_mode().mode == "i" -- 仅插入模式启用（命令行补全已单独禁用）
	end,
	appearance = {
		-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
		-- Adjusts spacing to ensure icons are aligned
		nerd_font_variant = "mono",
	},

	signature = {
		enabled = true,
		window = { border = vim.o.winborder, winblend = blend },
	},

	completion = {
		ghost_text = {
			enabled = false,
		},
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 700,
			window = { border = vim.o.winborder, winblend = blend },
		},
		list = {
			max_items = 30,
			selection = {
				-- 不自动选中第一项：菜单弹出后无选中，用 Ctrl+n 选中
				preselect = false,
				-- 选择候选时预览，Ctrl+y 确认，Ctrl+e 取消
				auto_insert = true,
			},
		},
		-- accept = { auto_brackets = { enabled = true } },
		menu = {
			border = vim.o.winborder,
			winblend = blend,
			scrollbar = false,
			draw = {
				align_to = "label", -- or 'none' to disable, or 'cursor' to align to the cursor
				-- Left and right padding, optionally { left, right } for different padding on each side
				padding = 1,
				-- Gap between columns
				gap = 2,
				-- Priority of the cursorline highlight, setting this to 0 will render it below other highlights
				cursorline_priority = 10000,
				-- Use treesitter to highlight the label text for the given list of sources
				-- treesitter = {},
				treesitter = { "lsp" },

				-- Components to render, grouped by column
				columns = { { "label", "label_description", gap = 2 }, { "kind_icon", "kind", gap = 1 } },
			},
		},
	},

	-- The default snippet engine uses vim.snippet with friendly-snippets.
	sources = {
		default = { "lsp", "buffer", "path", "snippets" },
	},

	cmdline = {
		enabled = false,
	},

	fuzzy = { implementation = "lua" },
})

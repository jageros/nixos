local blend = require("darcula").blend

require("blink.cmp").setup({
	enabled = function()
		return vim.api.nvim_get_mode().mode == "i" -- 仅插入模式启用（命令行补全已单独禁用）
	end,
	appearance = {
		-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
		-- Adjusts spacing to ensure icons are aligned
		nerd_font_variant = "mono",
	},

	-- (Default) Only show the documentation popup when manually triggered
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
			-- 输入满 2 个字符才自动弹出补全菜单（手动 <C-space> 不受此限制）
			-- auto_show = function(ctx)
			-- 	return #ctx.get_keyword() >= 2
			-- end,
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

	-- Default list of enabled providers defined so that you can extend it
	-- elsewhere in your config, without redefining it, due to `opts_extend`
	sources = {
		default = { "lsp", "buffer", "path", "snippets" },
	},

	cmdline = {
		enabled = false,
	},

	fuzzy = { implementation = "lua" },
})

local M = {}

M.specs = {
	{
		"saghen/blink.cmp",
		dependencies = {
			"saghen/blink.lib",
			"rafamadriz/friendly-snippets",
		},
	},
	{
		"wookayin/wilder.nvim",
		event = "CmdlineEnter",
		config = function()
			local wilder = require("wilder")
			-- Use the built-in filter and search without probing Python on startup.
			wilder.set_option("use_python_remote_plugin", 0)
			wilder.setup({
				modes = { ":", "/", "?" },
			})

			wilder.set_option("pipeline", {
				wilder.branch(
					{
						wilder.check(function(_, x) return vim.fn.empty(x) end),
						wilder.history(15)
					},
					wilder.cmdline_pipeline({
						fuzzy = 1,
						fuzzy_filter = wilder.vim_fuzzy_filter()
					}),
					wilder.search_pipeline()
				),
			})

			local gradient = { "#6897BB", "#6FAFBD", "#AFBF7E", "#B09D79", "#FFC66D" }
			for i, fg in ipairs(gradient) do
				gradient[i] = wilder.make_hl("WilderGradient" .. i, "Pmenu", { { a = 1 }, { a = 1 }, { foreground = fg } })
			end

			wilder.set_option("renderer", wilder.popupmenu_renderer(
				wilder.popupmenu_palette_theme({
					border = vim.o.winborder,
					max_height = "30%",
					min_height = "10%",
					min_width = "30%",
					prompt_position = "top",
					reverse = 0,
					highlights = {
						default = "NormalFloat",
						border = "FloatBorder",
						gradient = gradient,
					},
					highlighter = wilder.highlighter_with_gradient({
						wilder.basic_highlighter(),
					}),
					left = { " ", wilder.popupmenu_devicons() },
					right = { " ", wilder.popupmenu_scrollbar() },
				})
			))
		end,
	},
}

function M.setup()
	local blend = require("theme.darcula").blend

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
			menu = {
				border = vim.o.winborder,
				winblend = blend,
				scrollbar = false,
				draw = {
					align_to = "label",
					padding = 1,
					gap = 2,
					cursorline_priority = 10000,
					treesitter = { "lsp" },
					columns = { { "label", "label_description", gap = 2 }, { "kind_icon", "kind", gap = 1 } },
				},
			},
		},

		sources = {
			default = { "lsp", "buffer", "path", "snippets" },
		},

		cmdline = {
			enabled = false,
		},

		fuzzy = { implementation = "lua" },
	})
end

return M

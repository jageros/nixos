local M = {}

M.specs = {
	"stevearc/conform.nvim",
	"RRethy/vim-illuminate",
	{ "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },
	{ "echasnovski/mini.move", version = false, opts = {} },
	{ "echasnovski/mini.indentscope", version = false, opts = { symbol = "" } },
	{ "folke/todo-comments.nvim", dependencies = "nvim-lua/plenary.nvim", opts = {} },
	{
		"jiaoshijie/undotree",
		dependencies = "nvim-lua/plenary.nvim",
		lazy = true,
		main = "undotree",
		opts = {
			float_diff = true,
			layout = "left_bottom",
			position = "left",
			ignore_filetype = { "undotree", "undotreeDiff", "qf", "TelescopePrompt", "spectre_panel", "tsplayground" },
			window = {
				border = vim.o.winborder,
			},
		},
	},
	{
		"obmutescences/true-zen.nvim",
		cmd = { "TZAtaraxis", "TZFocus", "TZMinimalist", "TZNarrow" },
		main = "true-zen",
		opts = {
			modes = {
				ataraxis = {
					shade = "dark",
					backdrop = 0,
					minimum_writing_area = { width = 70, height = 100 },
					quit_untoggles = true,
					padding = { left = 52, right = 52, top = 0, bottom = 0 },
				},
				minimalist = {
					ignored_buf_types = { "nofile" },
					minimum_writing_area = { width = 90 },
					options = {
						number = false,
						relativenumber = false,
						showtabline = 0,
						signcolumn = "no",
						statusline = "",
						cmdheight = 1,
						laststatus = 0,
						showcmd = false,
						numberwidth = 1,
						ruler = false,
						showmode = false,
					},
				},
				narrow = { folds_style = "informative", run_ataraxis = true },
			},
			integrations = {
				tmux = false,
				kitty = { enabled = false, font = "+3" },
				twilight = false,
				lualine = false,
			},
		},
	},
}

function M.setup()
	local conform = require("conform")
	local prettier = { "prettier", timeout_ms = 10000, lsp_format = "never" }
	local function web_formatter(bufnr)
		if require("lsp.frontend").biome_root(bufnr) then
			return { "biome", timeout_ms = 10000, lsp_format = "never" }
		end
		return prettier
	end

	conform.setup({
		default_format_opts = {
			timeout_ms = 8000,
			lsp_format = "fallback",
		},
		format_on_save = {},
		formatters = {
			biome = { command = "biome" },
		},
		formatters_by_ft = {
			lua = { "stylua" },
			go = { "goimports" },
			python = { "ruff_fix", "ruff_format" },
			javascript = web_formatter,
			javascriptreact = web_formatter,
			typescript = web_formatter,
			typescriptreact = web_formatter,
			vue = prettier,
			css = web_formatter,
			scss = prettier,
			less = prettier,
			html = prettier,
			json = web_formatter,
			jsonc = web_formatter,
			yaml = prettier,
			markdown = prettier,
			["markdown.mdx"] = prettier,
			graphql = web_formatter,
			handlebars = prettier,
		},
	})

	vim.api.nvim_create_user_command("Format", function()
		if vim.bo.buftype == "" and vim.bo.modifiable then
			conform.format({ async = true })
		end
	end, { desc = "Format with Conform, falling back to LSP" })

	require("illuminate").configure({
		providers = {
			"lsp",
			"regex",
		},
		delay = 1000,
		filetype_overrides = {},
		filetypes_denylist = {
			"dirbuf",
			"dirvish",
			"fugitive",
		},
		filetypes_allowlist = {},
		modes_denylist = {},
		modes_allowlist = {},
		providers_regex_syntax_denylist = {},
		providers_regex_syntax_allowlist = {},
		under_cursor = true,
		large_file_cutoff = 10000,
		min_count_to_highlight = 2,
		should_enable = function(_)
			return true
		end,
		case_insensitive_regex = true,
	})
end

return M

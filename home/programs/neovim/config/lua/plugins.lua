-- Home Manager owns the seed. Lazy needs a writable lockfile for updates.
local seed = vim.fn.stdpath("config") .. "/lazy-lock.json"
local data = table.concat(vim.fn.readfile(seed), "\n")
local state = vim.fn.stdpath("state")
local lockfile = state .. "/lazy-lock-" .. vim.fn.sha256(data):sub(1, 16) .. ".json"
if not vim.uv.fs_stat(lockfile) then
	vim.fn.mkdir(state, "p")
	assert(vim.uv.fs_copyfile(seed, lockfile))
end

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	local revision = vim.json.decode(data)["lazy.nvim"].commit
	local output = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--no-checkout",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
	assert(vim.v.shell_error == 0, output)
	output = vim.fn.system({ "git", "-C", lazypath, "checkout", "--detach", revision })
	assert(vim.v.shell_error == 0, output)
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	"DrKJeff16/project.nvim",

	-- lualine
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "kyazdani42/nvim-web-devicons" },
	},

	-- Undo Tree
	-- "mbbill/undotree",
	{
		"jiaoshijie/undotree",
		dependencies = "nvim-lua/plenary.nvim",
		lazy = true,
		config = function() require("conf.undotree") end,
	},

	-- " Go
	"ray-x/go.nvim",
	{ "ray-x/guihua.lua", build = "cd lua/fzy && make" },

	-- auto pairs
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			require("nvim-autopairs").setup({})
		end,
	},
	{
		"windwp/nvim-ts-autotag",
		ft = { "javascriptreact", "typescriptreact" },
		-- The plugin also registers future FileType events. Keep plain TS generics untouched.
		opts = {
			opts = { enable_close = false, enable_rename = false },
			per_filetype = {
				javascriptreact = { enable_close = true, enable_rename = true },
				typescriptreact = { enable_close = true, enable_rename = true },
			},
		},
	},

	-- comment
	-- {
	-- 	"numToStr/Comment.nvim",
	-- 	config = function()
	-- 		require("Comment").setup()
	-- 	end,
	-- },

	-- find and grep
	"kyazdani42/nvim-web-devicons",

	-- LSP server
	"neovim/nvim-lspconfig",
	"williamboman/mason.nvim", -- Helper for installing most language servers
	"williamboman/mason-lspconfig.nvim",

	-- TypeScript and React
	"yioneko/nvim-vtsls",

	-- Completion, native snippets and signature help
	{
		"saghen/blink.cmp",
		dependencies = {
			"saghen/blink.lib",
			"rafamadriz/friendly-snippets",
		},
	},

	-- NvimTree
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = "kyazdani42/nvim-web-devicons",
	},

	-- Parsers, queries and highlighting share one manager.
	{
		"romus204/tree-sitter-manager.nvim",
		lazy = false,
		config = function()
			local ensure_installed = {
				"bash",
				"json",
				"lua",
				"python",
				"go",
				"vim",
				"gomod",
				"toml",
				"yaml",
				"html",
				"http",
				"javascript",
				"markdown",
				"markdown_inline",
				"typescript",
				"tsx",
				"proto",
				"sql",
				"regex",
				"gowork",
				"gosum",
				"gotmpl",
				"comment",
				"latex",
				"typst",
			}
			require("tree-sitter-manager").setup({
				ensure_installed = ensure_installed,
				highlight = true,
				noauto_install = {
					"lua",
					"markdown",
					"markdown_inline",
					"query",
					"vim",
					"vimdoc",
				},
			})
		end,
	},

	-- start bord
	{
		"startup-nvim/startup.nvim",
		dependencies = "nvim-lua/plenary.nvim",
		config = function()
			require("startup").setup(require("conf.start"))
		end,
	},

	-- find and Replace
	{
		"MagicDuck/grug-far.nvim",
		-- Note (lazy loading): grug-far.lua defers all it's requires so it's lazy by default
		-- additional lazy config to defer loading is not really needed...
		config = function()
			-- optional setup call to override plugin options
			-- alternatively you can set options with vim.g.grug_far = { ... }
			require("grug-far").setup({
				-- options, see Configuration section below
				-- there are no required options atm
			})
		end,
	},

	-- rainbow color ({})
	-- orgin HiPhish, use this fixed error
	"nicholasxjy/rainbow-delimiters.nvim",

	-- hlargs function param color
	{
		"m-demare/hlargs.nvim",
		config = function()
			require("hlargs").setup({
				color = require("darcula").fg,
			})
			require("hlargs").enable()
		end,
	},
	-- highlight cursor word
	"RRethy/vim-illuminate",

	-- hop easy to move
	{
		"smoka7/hop.nvim",
		version = "*",
		opts = {},
	},

	-- zen mode
	{
		"obmutescences/true-zen.nvim",
		cmd = { "TZAtaraxis", "TZFocus", "TZMinimalist", "TZNarrow" },
		config = function() require("conf.true-zen") end,
	},

	-- highlight todo
	{
		"folke/todo-comments.nvim",
		dependencies = "nvim-lua/plenary.nvim",
		config = function()
			require("todo-comments").setup({
				-- your configuration comes here
				-- or leave it empty to use the default settings
				-- refer to the configuration section below
			})
		end,
	},

	-- gitsigns
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		cmd = "Gitsigns",
		opts = { current_line_blame = true },
	},

	-- Telescope
	{
		"nvim-telescope/telescope.nvim",
		cmd = "Telescope",
		init = function()
			-- The first code action can need the picker before any :Telescope command.
			local select = vim.ui.select
			vim.ui.select = function(...)
				vim.ui.select = select
				require("lazy").load({ plugins = { "telescope.nvim" } })
				return vim.ui.select(...)
			end
		end,
		config = function() require("conf.telescope") end,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"kyazdani42/nvim-web-devicons",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			"nvim-telescope/telescope-ui-select.nvim",
			"nvim-telescope/telescope-file-browser.nvim",
		},
	},

	-- cmdline
	{
		"wookayin/wilder.nvim",
		event = "CmdlineEnter",
		config = function() require("conf.wilder") end,
	},

	-- {
	-- 	"jackMort/ChatGPT.nvim",
	-- 	event = "VeryLazy",
	-- 	-- config = function()
	-- 	-- 	require("chatgpt").setup()
	-- 	-- end,
	-- 	dependencies = {
	-- 		"MunifTanjim/nui.nvim",
	-- 		"nvim-lua/plenary.nvim",
	-- 		"nvim-telescope/telescope.nvim",
	-- 	},
	-- },

	-- dap
	{
		"mfussenegger/nvim-dap",
		ft = "go",
		cmd = {
			"DapContinue", "DapToggleBreakpoint", "DapClearBreakpoints", "DapToggleRepl",
			"DapStepOver", "DapStepInto", "DapStepOut", "DapPause", "DapTerminate",
			"DapDisconnect", "DapRestartFrame", "DapNew", "DapEval", "DapSetLogLevel", "DapShowLog",
		},
		dependencies = {
			"nvim-neotest/nvim-nio",
			"rcarriga/nvim-dap-ui",
			"theHamsta/nvim-dap-virtual-text",
		},
		config = function() require("conf.dap") end,
	},
	-- colors
	{
		"brenoprata10/nvim-highlight-colors",
		config = function()
			require("nvim-highlight-colors").setup({})
		end,
	},

	-- lsp format
	{
		"stevearc/conform.nvim",
	},

	-- Telescope owns vim.ui.select. Dressing only handles free-form input.
	{
		"stevearc/dressing.nvim",
		opts = {
			select = { enabled = false },
			input = { border = vim.o.winborder, win_options = { winblend = require("darcula").blend } },
		},
	},
	{
		"ziontee113/icon-picker.nvim",
		cmd = { "IconPickerNormal", "IconPickerInsert", "IconPickerYank" },
		config = function()
			require("icon-picker").setup({
				disable_legacy_commands = true,
			})
		end,
	},

	-- Keep normal diffs side by side. Only conflicts need a third, editable pane.
	{
		"sindrets/diffview.nvim",
		cmd = {
			"DiffviewOpen", "DiffviewFileHistory", "DiffviewClose", "DiffviewFocusFiles",
			"DiffviewToggleFiles", "DiffviewRefresh", "DiffviewLog",
		},
		opts = { view = { merge_tool = { layout = "diff3_mixed" } } },
	},

	-- trouble
	{
		"folke/trouble.nvim",
		cmd = "Trouble",
		config = function()
			require("trouble").setup({})
		end,
	},

	-- lspsaga.nvim
	{
		"nvimdev/lspsaga.nvim",
		event = "LspAttach",
		cmd = "Lspsaga",
		config = function() require("conf.lspsaga") end,
	},

	-- show indent
	{
		"echasnovski/mini.indentscope",
		version = false,
		config = function()
			require("mini.indentscope").setup({
				symbol = "",
			})
		end,
	},

	-- select move
	{
		"echasnovski/mini.move",
		version = false,
		opts = {},
	},

	-- line diagnostic
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "VeryLazy",
		config = function() require("conf.line-diagnostic") end,
	},

	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			win = { border = vim.o.winborder, padding = { 1, 2 }, wo = { winblend = require("darcula").blend } },
		},
	},

	-- Markdown
	{
		"brianhuster/live-preview.nvim",
		cmd = "LivePreview",
		config = function()
			require("livepreview.config").set({ address = "127.0.0.1", dynamic_root = true })
		end,
	},
	{
		"blackhat-7/vellum.nvim",
		ft = "markdown",
		opts = {},
	},
}, {
	lockfile = lockfile,
	ui = { border = vim.o.winborder, backdrop = 100 },
})

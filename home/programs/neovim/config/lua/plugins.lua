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
	-- root dir change
	-- orgin repo
	-- "ahmedkhalf/project.nvim",
	-- "TheLeoP/project.nvim",
	{
		"DrKJeff16/project.nvim",
		dependencies = { -- OPTIONAL. Choose any of the following
			{
				"nvim-telescope/telescope.nvim",
				dependencies = { "nvim-lua/plenary.nvim" },
			},
		},
		opts = {},
	},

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
	},

	-- " Go
	"ray-x/go.nvim",
	"ray-x/guihua.lua",

	-- auto pairs
	{
		"windwp/nvim-autopairs",
		config = function()
			require("nvim-autopairs").setup({})
		end,
	},

	-- comment
	-- {
	-- 	"numToStr/Comment.nvim",
	-- 	config = function()
	-- 		require("Comment").setup()
	-- 	end,
	-- },

	-- themes
	"shaunsingh/nord.nvim",
	"yazeed1s/oh-lucy.nvim",
	"folke/tokyonight.nvim",
	-- "marko-cerovac/material.nvim",
	"sainnhe/everforest",
	-- "themercorp/themer.lua",
	-- {
	-- 	"hardhackerlabs/theme-vim",
	-- 	config = function()
	-- 		-- vim.cmd.colorscheme("hardhacker")
	-- 	end,
	-- },
	-- {
	-- 	"AlexvZyl/nordic.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		-- require('nordic').load()
	-- 	end,
	-- },
	-- { "Mofiqul/dracula.nvim" },
	-- {
	-- 	"0xstepit/flow.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	opts = {
	-- 		-- Your configuration options here.
	-- 	},
	-- },
	-- {
	-- 	"dgox16/oldworld.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- },
	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },
	-- "frenzyexists/aquarium-vim",

	-- find and grep
	"kyazdani42/nvim-web-devicons",

	-- LSP server
	"neovim/nvim-lspconfig",
	"williamboman/mason.nvim", -- Helper for installing most language servers
	"williamboman/mason-lspconfig.nvim",
	"ray-x/lsp_signature.nvim", -- show function signature when typing

	-- vue
	"yioneko/nvim-vtsls",

	-- lsp help
	{
		"ray-x/navigator.lua",
		dependencies = {
			{ "ray-x/guihua.lua", build = "cd lua/fzy && make" },
			{ "neovim/nvim-lspconfig" },
		},
	},

	-- 代码片段，用于cmp自动提示
	"L3MON4D3/LuaSnip", -- Snippet engine

	-- cmp
	{
		"hrsh7th/nvim-cmp",
		"hrsh7th/cmp-buffer", -- buffer completions
		"hrsh7th/cmp-path", -- path completions
		"hrsh7th/cmp-cmdline", -- cmdline completions
		"saadparwaiz1/cmp_luasnip", -- snippet completions
		"hrsh7th/cmp-nvim-lsp",
		"hrsh7th/cmp-nvim-lua",
		"f3fora/cmp-spell", -- spell check
		"onsails/lspkind.nvim", -- cmp kind
		"lukas-reineke/cmp-rg",
	},
	-- {
	-- 	"saghen/blink.cmp",
	-- 	-- optional: provides snippets for the snippet source
	-- 	dependencies = { "rafamadriz/friendly-snippets" },
	--
	-- 	-- use a release tag to download pre-built binaries
	-- 	version = "1.*",
	-- },

	{
		"saghen/blink.cmp",
		dependencies = {
			"saghen/blink.lib",
			-- optional: provides snippets for the snippet source
			"rafamadriz/friendly-snippets",
		},
	},

	-- NvimTree
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = "kyazdani42/nvim-web-devicons",
	},

	-- Treesitter (lightweight parser management)
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
	},
	{
		"romus204/tree-sitter-manager.nvim",
		dependencies = {}, -- tree-sitter CLI must be installed system-wide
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
				"vue",
				"html",
				"http",
				"javascript",
				"markdown",
				"markdown_inline",
				"typescript",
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
		dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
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
	"folke/zen-mode.nvim",
	"obmutescences/true-zen.nvim",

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
		config = function()
			require("gitsigns").setup()
		end,
	},

	-- Telescope
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"kyazdani42/nvim-web-devicons",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			"nvim-telescope/telescope-ui-select.nvim",
			"kkharji/sqlite.lua",
			"nvim-telescope/telescope-frecency.nvim",
			"nvim-telescope/telescope-file-browser.nvim",
			"nvim-telescope/telescope-project.nvim",
			"smartpde/telescope-recent-files",
			"jonarrien/telescope-cmdline.nvim",
		},
	},

	-- noice
	-- {
	-- 	"folke/noice.nvim",
	-- 	enabled = true,
	-- 	-- 完整配置在 lua/conf/noice.lua；不写 opts，避免 lazy 自动 setup 造成二次初始化
	-- 	dependencies = {
	-- 		-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
	-- 		"MunifTanjim/nui.nvim",
	-- 		-- OPTIONAL:
	-- 		--   `nvim-notify` is only needed, if you want to use the notification view.
	-- 		--   If not available, we use `mini` as the fallback
	-- 		"rcarriga/nvim-notify",
	-- 	},
	-- },

	-- cmdline
	"wookayin/wilder.nvim",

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
	"theHamsta/nvim-dap-virtual-text",
	{
		"rcarriga/nvim-dap-ui",
		dependencies = {
			"mfussenegger/nvim-dap",
			"nvim-neotest/nvim-nio",
		},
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

	-- pick icon
	"stevearc/dressing.nvim",
	{
		"ziontee113/icon-picker.nvim",
		config = function()
			require("icon-picker").setup({
				disable_legacy_commands = true,
			})
		end,
	},

	-- {
	-- 	"ThePrimeagen/refactoring.nvim",
	-- 	dependencies = {
	-- 		{ "nvim-lua/plenary.nvim" },
	-- 		{ "nvim-treesitter/nvim-treesitter" },
	-- 		"lewis6991/async.nvim",
	-- 	},
	-- 	config = function()
	-- 		require("refactoring").setup({})
	-- 	end,
	-- },

	-- float term
	-- { "akinsho/toggleterm.nvim", version = "*", config = true },

	-- git diffent view
	"sindrets/diffview.nvim",

	{
		"xiyaowong/transparent.nvim",
		init = function() vim.g.transparent_enabled = false end,
	},

	-- trouble
	{
		"folke/trouble.nvim",
		config = function()
			require("trouble").setup({})
		end,
	},

	-- lspsaga.nvim
	"nvimdev/lspsaga.nvim",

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
		event = "VeryLazy", -- Or `LspAttach`
		priority = 1000, -- needs to be loaded in first
	},

	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			win = { border = vim.o.winborder, padding = { 1, 2 }, wo = { winblend = require("darcula").blend } },
		},
	},

	-- colorful cmp menu
	"xzbdmw/colorful-menu.nvim",

	-- markdown
	-- {
	-- 	"MeanderingProgrammer/render-markdown.nvim",
	-- 	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" }, -- if you use the mini.nvim suite
	-- 	-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
	-- 	-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
	-- 	opts = {},
	-- },

	{
		"blackhat-7/vellum.nvim",
		ft = "markdown",
		opts = {},
	},
}, {
	lockfile = lockfile,
	ui = { border = vim.o.winborder, backdrop = 100 },
})

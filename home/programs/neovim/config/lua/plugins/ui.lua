local M = {}

M.specs = {
	"kyazdani42/nvim-web-devicons",
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "kyazdani42/nvim-web-devicons" },
	},
	{
		"startup-nvim/startup.nvim",
		dependencies = "nvim-lua/plenary.nvim",
		config = function()
			require("startup").setup(require("plugins.ui.dashboard"))
		end,
	},
	-- Telescope owns vim.ui.select. Dressing handles free-form input.
	{
		"stevearc/dressing.nvim",
		opts = {
			select = { enabled = false },
			input = { border = vim.o.winborder, win_options = { winblend = require("theme.darcula").blend } },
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
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			win = { border = vim.o.winborder, padding = { 1, 2 }, wo = { winblend = require("theme.darcula").blend } },
		},
	},
}

function M.setup()
	require("plugins.ui.statusline")
end

return M

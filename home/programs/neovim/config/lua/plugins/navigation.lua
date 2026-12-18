local M = {}

M.specs = {
	"DrKJeff16/project.nvim",
	{ "smoka7/hop.nvim", version = "*", opts = {} },
	{ "MagicDuck/grug-far.nvim", opts = {} },
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = "kyazdani42/nvim-web-devicons",
	},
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
		config = function() require("plugins.navigation.telescope") end,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"kyazdani42/nvim-web-devicons",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			"nvim-telescope/telescope-ui-select.nvim",
			"nvim-telescope/telescope-file-browser.nvim",
		},
	},
}

function M.setup()
	require("plugins.navigation.tree")
	-- No detected projects is a normal session state. Skip only the empty-history notice.
	vim.g.project_history_no_data_notified = 1
	require("project").setup({
		patterns = { ".git", "go.mod", "package.json", "pyproject.toml" },
	})
end

return M

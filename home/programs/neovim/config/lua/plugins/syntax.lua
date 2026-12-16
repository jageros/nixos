local M = {}

M.specs = {
	{
		"romus204/tree-sitter-manager.nvim",
		lazy = false,
		config = function()
			require("tree-sitter-manager").setup({
				ensure_installed = {
					"bash", "json", "lua", "python", "go", "vim", "gomod", "toml", "yaml",
					"html", "http", "javascript", "markdown", "markdown_inline", "typescript",
					"tsx", "proto", "sql", "regex", "gowork", "gosum", "gotmpl", "comment",
					"latex", "typst",
				},
				highlight = true,
				noauto_install = { "lua", "markdown", "markdown_inline", "query", "vim", "vimdoc" },
			})
		end,
	},
	"nicholasxjy/rainbow-delimiters.nvim",
	{ "brenoprata10/nvim-highlight-colors", opts = {} },
	{
		"m-demare/hlargs.nvim",
		config = function()
			require("hlargs").setup({
				color = require("theme.darcula").fg,
			})
			require("hlargs").enable()
		end,
	},
}

function M.setup()
	vim.api.nvim_create_autocmd("FileType", {
		pattern = {
			"bash", "json", "lua", "python", "go",
			"vim", "gomod", "toml", "yaml",
			"html", "http", "javascript", "javascriptreact",
			"markdown", "markdown_inline", "typescript", "typescriptreact",
			"proto", "sql", "regex", "gowork", "gosum",
			"gotmpl", "comment", "latex", "typst",
		},
		callback = function()
			-- treesitter-based folding (built into Neovim)
			vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
			vim.wo.foldmethod = "expr"
		end,
	})
end

return M

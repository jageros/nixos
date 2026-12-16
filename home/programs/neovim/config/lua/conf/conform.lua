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

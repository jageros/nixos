local servers = {
	"bashls",
	"jsonls",
	"dockerls",
	"gopls",
	"golangci_lint_ls",
	"yamlls",
	"lua_ls",
	"vtsls",
	"eslint",
	"biome",
	"tailwindcss",
	"emmet_language_server",
	"ruff",
	"pyrefly",
}

require("lsp.handlers").setup()

-- Blink registers completion capabilities for all servers.
vim.lsp.config("gopls", require("lsp.go"))
vim.lsp.config("lua_ls", {
	flags = { debounce_text_changes = 500 },
	settings = {
		Lua = {
			runtime = { version = "LuaJIT", path = { "lua/?.lua", "lua/?/init.lua" } },
			diagnostics = { enable = true, globals = { "vim" } },
			completion = { callSnippet = "Both" },
			hint = { enable = true, typeCoverage = true },
			workspace = {
				library = { vim.env.VIMRUNTIME, vim.fn.stdpath("config") },
				checkThirdParty = false,
				maxPreload = 1000,
				preloadFileSize = 40000,
			},
			telemetry = { enable = false },
		},
	},
})
vim.lsp.config("ruff", { init_options = { settings = { logLevel = "info" } } })
vim.lsp.config("pyrefly", { settings = { pyrefly = { cmd = { "uv", "pyrefly" } } } })
require("lsp.frontend").setup()

require("lsp.mason").setup(servers)
vim.lsp.enable(servers)

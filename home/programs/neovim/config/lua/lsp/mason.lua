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
	-- "basedpyright",
	"ruff",
	-- "ty",
	-- "pylsp",
	"pyrefly",
}

local settings = {
	PATH = "append",
	ui = {
		border = vim.o.winborder,
		icons = {
			package_installed = "",
			package_pending = "◍",
			package_uninstalled = "",
		},
	},
	log_level = vim.log.levels.INFO,
	max_concurrent_installers = 4,
}

-- Blink registers completion capabilities for "*" when its plugin loads.
vim.lsp.config("gopls", require("conf.go"))

-- Keep the Lua editor integration and Ruff logging formerly supplied by Navigator.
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

for _, server in ipairs(servers) do
	local opts = {}
	if server == "basedpyright" then
		opts.settings = {
			basedpyright = {
				typeCheckingMode = "strict",
				autoSearchPaths = true,
				useLibraryCodeForTypes = true,
				autoImportCompletions = true,
				analysis = {
					diagnosticSeverityOverrides = {
						-- reportMissingParameterType = false,
						reportUnknownParameterType = false,
						strictDictionaryInference = false,
						reportExplicitAny = false,
					},
				},
			},
		}
	end
	if server == "pylsp" then
		opts.settings = {
			pylsp = {
				-- configurationSources = { "ruff" },
				plugins = {
					pycodestyle = {
						ignore = { "W391" },
						maxLineLength = 120,
						enabled = false,
					},
					autopep8 = {
						enabled = false,
					},
					flake8 = {
						enabled = false,
						maxLineLength = 120,
					},
					ruff = {
						enabled = false,
						lineLength = 120,
					},
					jedi_completion = { enabled = true },
					jedi_definition = { enabled = false },
					jedi_hover = { enabled = false },
					jedi_references = { enabled = false },
					jedi_signature_help = { enabled = false },
					jedi_symbols = { enabled = false },
					mccabe = { enabled = false },
					preload = { enabled = false },
					pydocstyle = { enabled = false },
					pyflakes = { enabled = false },
					pylint = { enabled = false },
					rope_autoimport = {
						enabled = true,
						completions = {
							enabled = false,
						},
						code_actions = {
							enabled = true,
						},
					},
					rope_completion = { enabled = false },
					yapf = { enabled = false },
					-- -- import sorting
					isort = { enabled = true },
				},
			},
		}
	end
	if server == "pyrefly" then
		opts.settings = {
			pyrefly = {
				cmd = { "uv", "pyrefly" },
			},
		}
		-- opts.on_attach = function(client, _)
		-- 	-- 如果是 pyrefly，就禁用它的这些能力
		-- 	if client.name == "pyrefly" then
		-- 		client.server_capabilities.definitionProvider = false
		-- 		client.server_capabilities.referencesProvider = false
		-- 		client.server_capabilities.documentSymbolProvider = true
		-- 		client.server_capabilities.workspaceSymbolProvider = false
		-- 		client.server_capabilities.hoverProvider = true
		-- 		-- 这样之后，pyrefly 就不会响应这些请求了
		-- 	end
		-- end
	end

	if opts.settings then
		vim.lsp.config(server, opts)
	end
end

require("lsp.frontend").setup()

-- mason-lspconfig refreshes the registry on setup, even with an empty install list.
local has_mason, mason = pcall(require, "mason")
if has_mason then
	mason.setup(settings)
	local missing = vim.tbl_filter(function(server)
		local cmd = vim.lsp.config[server].cmd
		return type(cmd) == "table" and vim.fn.executable(cmd[1]) == 0
	end, servers)
	if #missing > 0 then
		local ok, installer = pcall(require, "mason-lspconfig")
		if ok then
			installer.setup({ ensure_installed = missing, automatic_enable = false })
		end
	else
		-- Keep :LspInstall / :LspUninstall available alongside :Mason.
		pcall(require, "mason-lspconfig.api.command")
	end
end
vim.lsp.enable(servers)

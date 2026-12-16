local M = {}

local lockfiles = { "package-lock.json", "pnpm-lock.yaml", "yarn.lock", "bun.lock", "bun.lockb" }
local biome_configs = { "biome.json", "biome.jsonc", ".biome.json", ".biome.jsonc" }
local eslint_configs = {
	"eslint.config.js", "eslint.config.cjs", "eslint.config.mjs",
	"eslint.config.ts", "eslint.config.cts", "eslint.config.mts",
	".eslintrc", ".eslintrc.js", ".eslintrc.cjs", ".eslintrc.json", ".eslintrc.yml", ".eslintrc.yaml",
	"package.json",
}
local tailwind_configs = {
	"tailwind.config.js", "tailwind.config.cjs", "tailwind.config.mjs",
	"tailwind.config.ts", "tailwind.config.cts", "tailwind.config.mts",
	"package.json",
}

-- Project dependencies can execute JavaScript. Trust actual directories, never the launch cwd.
local function trusted_dir(root)
	local path = root and vim.uv.fs_realpath(root)
	if not path then
		return
	end
	for dir in vim.gsplit(vim.env.NVIM_TRUSTED_ROOTS or "~/workspace", ":", { trimempty = true }) do
		local base = vim.uv.fs_realpath(vim.fs.normalize(dir))
		if base and vim.fs.relpath(base, path) then
			return path
		end
	end
end

function M.use_workspace_tsdk(root)
	root = trusted_dir(root)
	if not root then
		return false
	end
	local sdk = vim.uv.fs_realpath(vim.fs.joinpath(root, "node_modules/typescript/lib/tsserver.js"))
	if not sdk or not vim.fs.relpath(root, sdk) then
		return false
	end
	return vim.iter(lockfiles):any(function(name)
		return vim.fn.filereadable(vim.fs.joinpath(root, name)) == 1
	end)
end

-- Read data only, never run a package manager or a project's config to detect its tools.
local function package_matches(file, predicate)
	local ok, pkg = pcall(function()
		return vim.json.decode(table.concat(vim.fn.readfile(file), "\n"))
	end)
	return ok and type(pkg) == "table" and predicate(pkg)
end

-- Check each package independently, including parent packages up to the repo root.
local function config_root(bufnr, markers, package_test)
	local repo = vim.fs.root(bufnr, ".git")
	local files = vim.fs.find(markers, {
		path = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)),
		upward = true,
		type = "file",
		stop = repo and vim.fs.dirname(repo),
		limit = package_test and math.huge or 1,
	})
	for _, file in ipairs(files) do
		if vim.fs.basename(file) ~= "package.json" or package_matches(file, package_test) then
			return vim.fs.dirname(file)
		end
	end
end

function M.biome_root(bufnr)
	return config_root(bufnr, biome_configs)
end

function M.setup()
	local type_hints = {
		variableTypes = { enabled = true, suppressWhenTypeMatchesName = true },
		functionLikeReturnTypes = { enabled = true },
	}
	-- Retain lspconfig's lockfile and Deno logic but don't group unrelated projects under $HOME.
	local vtsls_root = vim.lsp.config.vtsls.root_dir
	vim.lsp.config("vtsls", {
		filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
		root_dir = function(bufnr, on_dir)
			vtsls_root(bufnr, function(root)
				local file = vim.api.nvim_buf_get_name(bufnr)
				if file ~= "" and root == vim.fn.getcwd() then
					local markers = { lockfiles, ".git", { "package.json", "tsconfig.json", "jsconfig.json" } }
					root = vim.fs.root(bufnr, markers) or vim.fs.dirname(file)
				end
				on_dir(root)
			end)
		end,
		before_init = function(_, config)
			config.settings.vtsls = config.settings.vtsls or {}
			config.settings.vtsls.autoUseWorkspaceTsdk = M.use_workspace_tsdk(config.root_dir)
		end,
		settings = {
			typescript = {
				suggest = { autoImports = true },
				preferences = { includePackageJsonAutoImports = "on" },
				inlayHints = type_hints,
			},
			javascript = { suggest = { autoImports = true }, inlayHints = type_hints },
		},
		on_attach = function(client, bufnr)
			if vim.bo[bufnr].filetype ~= "javascript" and client:supports_method("textDocument/inlayHint", bufnr) then
				vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
			end
		end,
	})

	vim.lsp.config("biome", {
		cmd = { "biome", "lsp-proxy" },
		filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "css", "json", "jsonc", "graphql" },
		root_dir = function(bufnr, on_dir)
			local root = M.biome_root(bufnr)
			if root then
				on_dir(root)
			end
		end,
	})

	-- Keep lspconfig's :LspEslintFixAll. Conform owns formatting on save.
	vim.lsp.config("eslint", {
		cmd = { "vscode-eslint-language-server", "--stdio" },
		settings = { format = false },
		root_dir = function(bufnr, on_dir)
			if M.biome_root(bufnr) or vim.fs.root(bufnr, { { "deno.json", "deno.jsonc", "deno.lock" } }) then
				return
			end
			local root = config_root(bufnr, eslint_configs, function(pkg)
				return pkg.eslintConfig
			end)
			if trusted_dir(root) then
				on_dir(root)
			end
		end,
	})

	vim.lsp.config("tailwindcss", {
		cmd = { "tailwindcss-language-server", "--stdio" },
		root_dir = function(bufnr, on_dir)
			-- Tailwind v4 projects can declare the dependency without a config file.
			local root = config_root(bufnr, tailwind_configs, function(pkg)
				return vim.tbl_get(pkg, "dependencies", "tailwindcss")
					or vim.tbl_get(pkg, "devDependencies", "tailwindcss")
					or vim.tbl_get(pkg, "peerDependencies", "tailwindcss")
			end)
			if trusted_dir(root) then
				on_dir(root)
			end
		end,
	})

	vim.lsp.config("emmet_language_server", {
		root_markers = { { "package.json", "tsconfig.json", "jsconfig.json", ".git" } },
		workspace_required = true,
	})
end

return M

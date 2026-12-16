local M = {}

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

function M.setup(servers)
	local has_mason, mason = pcall(require, "mason")
	if not has_mason then return end
	mason.setup(settings)

	-- Skip mason-lspconfig's registry refresh when Nix provides every server.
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

return M

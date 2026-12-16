local M = {}

local status_ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if not status_ok then
	return
end

local capabilities = cmp_nvim_lsp.default_capabilities()

M.capabilities = capabilities
-- M.capabilities.textDocument.completion.completionItem.snippetSupport = true

-- TODO: backfill this to template
M.setup = function()
	local config = {
		-- disable virtual text
		virtual_text = false,
		-- virtual_text = {
		-- 	spacing = 4,
		-- 	source = "if_many",
		-- 	prefix = "●",
		-- 	-- this will set set the prefix to a function that returns the diagnostics icon based on the severity
		-- 	-- this only works on a recent 0.10.0 build. Will be set to "●" when not supported
		-- 	-- prefix = "icons",
		-- },
		update_in_insert = true,
		underline = false,
		severity_sort = false,
		float = {
			focusable = false,
			-- close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
			style = "minimal",
			border = nil,
			source = "always",
			header = "",
			prefix = "",
			-- scope = 'cursor',
		},
	}
	local signs = { Error = "󰅚 ", Warn = "󰀪 ", Hint = "󰌶 ", Info = " " }
	for type, icon in pairs(signs) do
		local hl = "DiagnosticSign" .. type
		vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
	end

	vim.diagnostic.config(config)
end

M.on_attach = function()
	vim.cmd([[command! Format lua vim.lsp.buf.format()]])
end

return M

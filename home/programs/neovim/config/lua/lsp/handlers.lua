local M = {}

function M.setup()
	local severity = vim.diagnostic.severity
	vim.diagnostic.config({
		-- tiny-inline-diagnostic renders messages alongside the code.
		virtual_text = false,
		update_in_insert = true,
		underline = false,
		severity_sort = false,
		signs = {
			text = {
				[severity.ERROR] = "󰅚",
				[severity.WARN] = "󰀪",
				[severity.HINT] = "󰌶",
				[severity.INFO] = "",
			},
		},
		float = {
			focusable = false,
			style = "minimal",
			border = vim.o.winborder,
			source = "always",
			header = "",
			prefix = "",
		},
	})
end

return M

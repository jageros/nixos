require("go").setup({
	disable_defaults = false,
	go = "go",
	goimports = "goimports",
	fillstruct = "gopls",
	gofmt = "gofumpt",
	tag_transform = false,
	tag_options = "json=omitempty",
	gotests_template = "",
	gotests_template_dir = "",
	comment_placeholder = "",
	icons = { breakpoint = "🧘", currentpos = "🏃" },
	verbose = false,
	-- lsp/init.lua owns server registration and diagnostic settings.
	lsp_cfg = false,
	diagnostic = false,
	gopls_cmd = { "gopls" },
	gopls_remote_auto = true,
	lsp_codelens = false,
	lsp_inlay_hints = { enable = false },
	lsp_on_client_start = function(_, bufnr)
		vim.keymap.set("n", "<Space>ff", "<Cmd>Format<CR>", { buffer = bufnr, desc = "Format code" })
	end,
	gocoverage_sign = "█",
	sign_priority = 0,
	dap_debug = true,
	-- plugins/debug.lua owns the UI and inline values.
	dap_debug_gui = false,
	dap_debug_vt = false,
	dap_port = 38697,
	dap_timeout = 15,
	dap_retries = 20,
	build_tags = "",
	textobjects = false,
	test_runner = "go",
	verbose_tests = true,
	run_in_floaterm = false,
	trouble = false,
	test_efm = false,
	luasnip = false,
})

-- Keep go.nvim's build flags, static checks and Go keymaps. Blink and Conform
-- provide completion capabilities and formatting for every language.
local gopls = require("go.lsp").config()
gopls.capabilities = nil
gopls.handlers = nil
gopls.settings.gopls = vim.tbl_deep_extend("force", gopls.settings.gopls, {
	-- Distinguish package qualifiers from local variables in Darcula.
	semanticTokens = true,
	semanticTokenTypes = {
		string = false, comment = false, number = false,
		variable = false, parameter = false, property = false,
	},
	analyses = { ST1000 = false },
})
return gopls

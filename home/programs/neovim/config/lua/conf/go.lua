require("go").setup({
	disable_defaults = false, -- true|false when true set false to all boolean settings and replace all table
	-- settings with {}
	go = "go", -- go command, can be go[default] or go1.18beta1
	goimports = "goimports", -- goimport command, can be gopls[default] or goimport
	-- goimport = nil, -- goimport command, can be gopls[default] or goimport
	fillstruct = "gopls", -- can be nil (use fillstruct, slower) and gopls
	gofmt = "gofumpt", --gofmt cmd,
	-- gofmt = nil, --gofmt cmd,
	-- max_line_len = 128, -- max line length in golines format, Target maximum line length for golines
	tag_transform = false, -- can be transform option("snakecase", "camelcase", etc) check gomodifytags for details and more options
	tag_options = "json=omitempty", -- sets options sent to gomodifytags, i.e., json=omitempty
	gotests_template = "", -- sets gotests -template parameter (check gotests for details)
	gotests_template_dir = "", -- sets gotests -template_dir parameter (check gotests for details)
	comment_placeholder = "", -- comment_placeholder your cool placeholder e.g. ﳑ       
	icons = { breakpoint = "🧘", currentpos = "🏃" }, -- setup to `false` to disable icons setup
	verbose = false, -- output loginf in messages
	-- Let lsp/mason.lua enable gopls and lsp/handlers.lua handle diagnostics.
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
	sign_priority = 0, -- change to a higher number to override other signs
	dap_debug = true, -- set to false to disable dap
	-- conf/dap.lua owns the UI and inline values for all DAP sessions.
	dap_debug_gui = false,
	dap_debug_vt = false,
	dap_port = 38697, -- can be set to a number, if set to -1 go.nvim will pickup a random port
	dap_timeout = 15, --  see dap option initialize_timeout_sec = 15,
	dap_retries = 20, -- see dap option max_retries
	build_tags = "", -- set default build tags
	textobjects = false, -- Requires the legacy nvim-treesitter.configs API.
	test_runner = "go", -- one of {`go`, `richgo`, `dlv`, `ginkgo`, `gotestsum`}
	verbose_tests = true, -- set to add verbose flag to tests deprecated, see '-v' option
	run_in_floaterm = false, -- set to true to run in float window. :GoTermClose closes the floatterm
	-- float term recommend if you use richgo/ginkgo with terminal color

	floaterm = { -- position
		posititon = "auto", -- one of {`top`, `bottom`, `left`, `right`, `center`, `auto`}
		width = 0.45, -- width of float window if not auto
		height = 0.98, -- height of float window if not auto
	},
	trouble = false, -- true: use trouble to open quickfix
	test_efm = false, -- errorfomat for quickfix, default mix mode, set to true will be efm only
	luasnip = false, -- enable included luasnip snippets. you can also disable while add lua/snips folder to luasnip load
	--  Do not enable this if you already added the path, that will duplicate the entries
	on_jobstart = function(cmd)
		_ = cmd
	end, -- callback for stdout
	on_stdout = function(err, data)
		_, _ = err, data
	end, -- callback when job started
	on_stderr = function(err, data)
		_, _ = err, data
	end, -- callback for stderr
	on_exit = function(code, signal, output)
		_, _, _ = code, signal, output
	end, -- callback for jobexit, output : string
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

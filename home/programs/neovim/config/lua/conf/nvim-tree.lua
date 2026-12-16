local status_ok, nvim_tree = pcall(require, "nvim-tree")
if not status_ok then
	vim.notify("nvim-tree not found!")
	return
end

-- SymbolsNF 3.4 lacks the WGSL glyph (U+E955). Use the code file icon.
if not vim.g.neovide and vim.env.TERM_PROGRAM == "iTerm.app" then
	require("nvim-web-devicons").setup({
		override_by_extension = {
			wgsl = { icon = "", color = "#005A9C", cterm_color = "25", name = "WebGPUShadingLanguage" },
		},
	})
end

nvim_tree.setup({
	disable_netrw = true,
	hijack_netrw = true,
	open_on_tab = true,
	hijack_cursor = false,
	update_cwd = true,
	sync_root_with_cwd = true,
	respect_buf_cwd = true,
	reload_on_bufenter = true,
	renderer = {
		root_folder_label = ":t",
		highlight_git = "name",
		icons = {
			glyphs = {
				folder = { default = "", open = "", arrow_closed = "", arrow_open = "" },
			},
		},
	},
	filesystem_watchers = {
		enable = true,
	},
	diagnostics = {
		enable = true,
		icons = {
			hint = "",
			info = "",
			warning = "",
			error = "",
		},
	},
	update_focused_file = {
		enable = true,
		update_cwd = true,
		ignore_list = {},
		update_root = true,
	},
	git = {
		enable = true,
		ignore = false,
		timeout = 500,
	},
	view = {
		width = 32,
		-- height = 30,
		-- hide_root_folder = false,
		side = "left",
		number = false,
		relativenumber = false,
		float = { enable = false },
	},
	filters = {
		dotfiles = false,
		git_clean = false,
		no_buffer = false,
		custom = {
			"__pycache__",
			".venv",
			".ropeproject",
			".pytest_cache",
			"dist",
			"^target$",
			"^package%-lock\\.json$",
			"^go\\.sum$",
			"^node_modules$",
		},
		exclude = {
			".gitignore",
			"cache/",
		},
	},
	actions = {
		open_file = {
			resize_window = true, -- close half-screen usage when open a new file
		},
	},
})

-- Directory buffers can turn into the tree before or after VimEnter.
-- Wait for nvim-tree to finish, then add an editor only for a lone tree.
local api = require("nvim-tree.api")
api.events.subscribe(api.events.Event.TreeOpen, vim.schedule_wrap(function()
	local tree = api.tree.winid()
	local layout = vim.fn.winlayout()
	if not tree or layout[1] ~= "leaf" or layout[2] ~= tree then
		return
	end

	local editor = vim.api.nvim_open_win(vim.api.nvim_create_buf(true, false), false, {
		win = tree,
		split = "right",
	})
	vim.wo[editor].winfixwidth = false
	vim.api.nvim_win_set_width(tree, math.min(32, math.floor(vim.o.columns / 3)))
end))

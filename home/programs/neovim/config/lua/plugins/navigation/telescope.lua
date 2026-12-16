local telescope = require("telescope")
local refine = { i = { ["<F8>"] = require("telescope.actions").to_fuzzy_refine } }

vim.api.nvim_create_autocmd("FileType", {
	pattern = "TelescopeResults",
	callback = function(ctx)
		vim.api.nvim_buf_call(ctx.buf, function()
			vim.fn.matchadd("TelescopeParent", "\t\t.*$")
			vim.api.nvim_set_hl(0, "TelescopeParent", { link = "Comment" })
		end)
	end,
})

local function formattedName(_, path)
	local tail = vim.fs.basename(path)
	local parent = vim.fs.dirname(path)
	if parent == "." then
		return tail
	end
	return string.format("%s\t\t%s", tail, parent)
end

-- Include a full grid cell of background between the bordered cards.
local layouts = require("telescope.pickers.layout_strategies")
layouts.darcula = function(...)
	local layout = layouts.horizontal(...)
	local preview, results, prompt = layout.preview, layout.results, layout.prompt
	if preview and preview.width > 4 then
		if preview.col > results.col then preview.col = preview.col + 1 end
		preview.width = preview.width - 1
	end
	if results.height > 3 then
		if results.line > prompt.line then results.line = results.line + 1 end
		results.height = results.height - 1
	end
	return layout
end

local tel_config = {
	defaults = {
		winblend = require("theme.darcula").blend,
		layout_strategy = "darcula",
		border = true,
		borderchars = vim.g.neovide and { " ", " ", " ", " ", " ", " ", " ", " " } or nil,
		previewer = false,
		prompt_prefix = "  ",
		selection_caret = "  ",
		file_ignore_patterns = { "node_modules", "package-lock.json", "%.git/.", "target", "go.sum" },
		initial_mode = "insert",
		select_strategy = "reset",
		sorting_strategy = "ascending",
		color_devicons = true,
		set_env = { ["COLORTERM"] = "truecolor" },
		layout_config = {
			prompt_position = "top",
			preview_cutoff = 120,
		},
		vimgrep_arguments = {
			"rg",
			"--color=never",
			"--no-heading",
			"--with-filename",
			"--line-number",
			"--column",
			"--smart-case",
			"--hidden",
			"--glob=!.git/",
		},
	},
	pickers = {
		find_files = {
			previewer = false,
			path_display = formattedName,
			layout_config = {
				height = 0.5,
				width = 0.4,
				prompt_position = "top",
				preview_cutoff = 120,
			},
		},
		live_grep = {
			mappings = refine,
			only_sort_text = true,
			previewer = true,
			layout_config = {
				height = 0.5,
				width = 0.8,
				prompt_position = "top",
				preview_cutoff = 120,
			},
		},
		lsp_dynamic_workspace_symbols = { mappings = refine },
		oldfiles = {
			previewer = false,
			path_display = formattedName,
			layout_config = {
				height = 0.5,
				width = 0.4,
				prompt_position = "top",
				preview_cutoff = 120,
			},
		},
		commands = {
			previewer = false,
			path_display = formattedName,
			layout_config = {
				height = 0.5,
				width = 0.6,
				prompt_position = "top",
				preview_cutoff = 120,
			},
		},
		git_files = {
			previewer = false,
			path_display = formattedName,
			layout_config = {
				height = 0.4,
				prompt_position = "top",
				preview_cutoff = 120,
			},
		},
		buffers = {
			path_display = formattedName,
			previewer = false,
			initial_mode = "normal",
			layout_config = {
				height = 0.4,
				width = 0.6,
				prompt_position = "top",
				preview_cutoff = 120,
			},
		},
		current_buffer_fuzzy_find = {
			previewer = true,
			layout_config = {
				prompt_position = "top",
				preview_cutoff = 120,
			},
		},
		grep_string = {
			only_sort_text = true,
			previewer = true,
		},
		lsp_references = {
			show_line = false,
			previewer = true,
			layout_config = {
				height = 0.4,
				width = 0.6,
				prompt_position = "top",
			},
		},
		treesitter = {
			show_line = false,
			previewer = true,
		},
		colorscheme = {
			enable_preview = true,
		},
	},
	extensions = {
		fzf = {
			fuzzy = true, -- false will only do exact matching
			override_generic_sorter = true, -- override the generic sorter
			override_file_sorter = true, -- override the file sorter
			case_mode = "smart_case", -- or "ignore_case" or "respect_case"
		},
		-- The Darcula layout separates prompt and results, so each needs its own rounded border.
		["ui-select"] = {
			previewer = false,
			results_title = false,
			initial_mode = "normal",
			layout_config = { width = 0.5, height = 0.4 },
		},
	},
}

telescope.setup(tel_config)
telescope.load_extension("fzf")
telescope.load_extension("ui-select")
telescope.load_extension("file_browser")
telescope.load_extension("projects")

return {
	"yioneko/nvim-vtsls",
	{
		"windwp/nvim-ts-autotag",
		ft = { "javascriptreact", "typescriptreact" },
		-- The plugin also registers future FileType events. Keep plain TS generics untouched.
		opts = {
			opts = { enable_close = false, enable_rename = false },
			per_filetype = {
				javascriptreact = { enable_close = true, enable_rename = true },
				typescriptreact = { enable_close = true, enable_rename = true },
			},
		},
	},
}

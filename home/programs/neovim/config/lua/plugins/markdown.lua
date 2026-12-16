return {
	{
		"brianhuster/live-preview.nvim",
		cmd = "LivePreview",
		config = function()
			require("livepreview.config").set({ address = "127.0.0.1", dynamic_root = true })
		end,
	},
	{
		"blackhat-7/vellum.nvim",
		ft = "markdown",
		opts = {},
	},
}

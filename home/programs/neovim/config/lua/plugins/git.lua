return {
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		cmd = "Gitsigns",
		opts = { current_line_blame = true },
	},
	-- The third pane is the editable merge result.
	{
		"sindrets/diffview.nvim",
		cmd = {
			"DiffviewOpen", "DiffviewFileHistory", "DiffviewClose", "DiffviewFocusFiles",
			"DiffviewToggleFiles", "DiffviewRefresh", "DiffviewLog",
		},
		opts = { view = { merge_tool = { layout = "diff3_mixed" } } },
	},
}

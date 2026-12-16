-- return settings

local settings = {
	-- every line should be same width without escaped \
	header = {
		type = "text",
		oldfiles_directory = false,
		align = "center",
		fold_section = false,
		title = "Header",
		margin = 5,
		content = {
			" ",
			" ",
			" ",
			" ",
			" ",
			" ",
			" ",
			" ",
			" ",
			" ",
			-- " ",
			-- " ",
			-- " ",
			-- " ",
			-- " ",
			-- " ",
			-- " ",
			-- " ",
			-- " ",
			-- " ",
			" ███╗   ██╗ ███████╗ ██████╗  ██╗   ██╗ ██╗ ███╗   ███╗",
			" ████╗  ██║ ██╔════╝██╔═══██╗ ██║   ██║ ██║ ████╗ ████║",
			" ██╔██╗ ██║ █████╗  ██║   ██║ ██║   ██║ ██║ ██╔████╔██║",
			" ██║╚██╗██║ ██╔══╝  ██║   ██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║",
			" ██║ ╚████║ ███████╗╚██████╔╝  ╚████╔╝  ██║ ██║ ╚═╝ ██║",
			" ╚═╝  ╚═══╝ ╚══════╝ ╚═════╝    ╚═══╝   ╚═╝ ╚═╝     ╚═╝",
		},
		highlight = "",
		-- default_color = "#4EEE94",
		default_color = require("darcula").fg,
		oldfiles_amount = 0,
	},
	-- name which will be displayed and command
	body = {
		type = "mapping",
		oldfiles_directory = false,
		align = "center",
		fold_section = false,
		title = "Basic Commands",
		margin = 5,
		content = require("startup.themes.dashboard").body.content,
		-- everforest
		default_color = "",
		highlight = "String",

		-- hardhacker
		-- default_color = require("darcula").call,
		-- highlight = "",

		oldfiles_amount = 0,
	},
	clock = {
		type = "text",
		content = function()
			local clock = " " .. os.date("%H:%M")
			local date = " " .. os.date("%y-%m-%d")
			return { clock, date }
		end,
		oldfiles_directory = false,
		align = "center",
		fold_section = false,
		title = "",
		margin = 5,
		-- highlight = "TSString",
		highlight = "",
		-- default_color = "#FFFFFF",
		default_color = require("darcula").call,
		oldfiles_amount = 10,
	},

	options = {
		mapping_keys = true,
		cursor_column = 0.5,
		empty_lines_between_mappings = true,
		disable_statuslines = true,
		paddings = { 1, 3, 3, 0 },
	},
	colors = {
		-- background = "#1f2227",
		background = "none",
		folded_section = "#56b6c2",
	},
	parts = { "header", "body", "clock" },
}
return settings

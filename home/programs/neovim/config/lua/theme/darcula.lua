-- Shared Darcula palette for terminal Neovim and Neovide.
return {
	bg = "#0E1117", frame = "#080B10", bar = "#141923", panel = "#1A202B",
	line = "#1B2431", border = "#63758D", selected = "#2A3749",
	selection = "#204471", active = "#284667",
	fg = "#C0CDDB", gutter = "#8B98A7", comment = "#9DACBD",
	text = "#D6DEE9", muted = "#AAB6C4", accent = "#90C1FF",
	error = "#F08787", warn = "#E2BA75", added = "#8FC17A",

	-- Keep Go packages, types, receivers, declarations and calls distinct.
	keyword = "#FFAF6B", string = "#A6CF90", number = "#93C8EE", constant = "#D9B0E7",
	declaration = "#FFC66D", call = "#E2C699", package = "#BED587",
	type = "#86CED8", receiver = "#74C9FF",

	-- Neovide multiplies editor opacity by (1 - winblend / 100) for floats.
	blend = 9,
	glass = { editor_opacity = 0.88, frame_opacity = 0.72, blur = 12.0, radius = 0.60 },
}

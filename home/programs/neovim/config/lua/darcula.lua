-- GoLand's Darcula editor and Go-specific colors.
local palette = {
	bg = "#2B2B2B", fg = "#A9B7C6", gutter = "#606366", comment = "#808080",
	line = "#323232", selection = "#214283", keyword = "#CC7832", string = "#6A8759",
	number = "#6897BB", declaration = "#FFC66D", call = "#B09D79", constant = "#9876AA",
	package = "#AFBF7E", type = "#6FAFBD", receiver = "#4EADE5",
	frame = vim.g.neovide and "#414750" or "#3C3F41",
	panel = vim.g.neovide and "#23272D" or "#303133",
	border = "#515457", selected = "#45494D",
	active = "#30445D", text = "#C7C9CC", muted = "#94999F", accent = "#6A9BE6",
	error = "#E26D6D", warn = "#D5AB62", added = "#80A76A",
	blend = 8,
	glass = { opacity = 0.60, blur = 12.0, radius = 0.50 },
}

if vim.g.neovide then
	-- Limit light passing through the editor while keeping the frame and floats translucent.
	local glass = palette.glass
	glass.editor_opacity = 0.92
	palette.blend = math.floor(100 * (1 - glass.opacity / glass.editor_opacity) + 0.5)
	palette.bg = palette.panel
	palette.line = "#2B3037"

	-- Keep Darcula's hue distinctions legible over light desktop backgrounds.
	palette.fg = "#C0CDDB"
	palette.comment = "#B2BAC4"
	palette.string = "#A6CF90"
	palette.number = "#93C8EE"
	palette.keyword = "#FFAF6B"
	palette.constant = "#D9B0E7"
	palette.type = "#86CED8"
	palette.receiver = "#74C9FF"
	palette.package = "#BED587"
	palette.call = "#E2C699"
	palette.accent = "#90C1FF"
end

return palette

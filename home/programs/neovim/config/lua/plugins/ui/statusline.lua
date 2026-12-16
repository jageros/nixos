local M = {}
local c = require("theme.darcula")
local function wide()
	return vim.api.nvim_win_get_width(0) > 85
end
local function editor()
	return vim.bo.filetype ~= "NvimTree"
end

local base = { fg = c.muted, bg = c.bg }
local theme = {}
for mode, color in pairs({
	normal = c.type, insert = c.added, visual = c.declaration,
	replace = c.error, command = c.call, inactive = c.muted,
}) do
	theme[mode] = { a = { fg = color, bg = c.bg }, b = base, c = base }
end

local function sections(active)
	return {
		lualine_a = { { "mode", cond = function() return active and wide() and editor() end } },
		lualine_b = { { "branch", icon = "", cond = function() return not editor() or wide() end } },
		lualine_c = {
			{ "diff", cond = wide, diff_color = { added = { fg = c.added }, modified = { fg = c.number }, removed = { fg = c.error } } },
			{ "diagnostics", sources = { "nvim_diagnostic" }, cond = editor },
		},
		lualine_x = {
			{ "lsp_status", icon = "", cond = wide },
			{ "encoding", cond = wide },
			{ "filetype", icons_enabled = false, cond = wide },
		},
		lualine_y = { { "location", cond = editor } },
		lualine_z = { { "progress", cond = editor } },
	}
end
require("lualine").setup({
	options = { theme = theme, globalstatus = false, component_separators = "", section_separators = "" },
	sections = sections(true),
	inactive_sections = sections(false),
})

-- %{} is evaluated in the window whose bar is being drawn. Use %t so
-- filename characters (including percent signs) stay literal.
local icons = require("nvim-web-devicons")
-- Use icons supported by Neovide's bundled fallback font.
local title_icons = { NvimTree = "", markdown = "", yaml = "" }
function M.winbar()
	local tree = vim.bo.filetype == "NvimTree"
	local unnamed = vim.api.nvim_buf_get_name(0) == ""
	local focused = vim.api.nvim_get_current_win() == tonumber(vim.g.actual_curwin)
	local title = tree and "项目" or (unnamed and "未命名" or "%<%t")
	local label = focused and "%#DarculaTitle#" or "%#DarculaTitleNC#"
	local prefix = " "
	if vim.api.nvim_win_get_width(0) >= 12 then
		local ft = vim.bo.filetype
		local icon = title_icons[ft] or icons.get_icon_by_filetype(ft) or ""
		if vim.g.neovide and vim.fn.char2nr(icon) > 0xFFFF then icon = "" end
		local tint = tree and "%#DarculaFolder#" or "%#DarculaDocument#"
		prefix = "  " .. tint .. icon .. "  "
	end
	local state = ""
	if not tree and vim.bo.buftype == "" then
		if vim.bo.modified then state = " %#DarculaModified#●" end
		if vim.bo.readonly then state = state .. " %#DarculaTitleNC#" end
	end
	return "%#WinBar#" .. prefix .. label .. title .. state .. "%#WinBar#%="
end
vim.o.winbar = "%{%v:lua.require'plugins.ui.statusline'.winbar()%}"

if vim.g.neovide then
	function M.window_title()
		local project = vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
		if project == "" then project = "/" end
		local name = vim.fn.expand("%:t")
		if vim.bo.buftype ~= "" or name == "" then return project end
		return name .. (vim.bo.modified and " ●" or "") .. " — " .. project
	end
	vim.o.titlestring = "%{v:lua.require'plugins.ui.statusline'.window_title()}"
	vim.o.title = true
end

return M

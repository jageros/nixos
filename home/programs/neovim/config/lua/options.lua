--system--
vim.o.autochdir = false
vim.o.clipboard = "unnamedplus"

--editor--

vim.o.autoread = true
vim.o.cursorline = true
vim.o.number = true
-- vim.bo.noexpandtab = true
vim.o.autoindent = true
vim.o.foldenable = false
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.smartcase = true
vim.o.showcmd = true
vim.o.wildmenu = true
vim.o.ignorecase = true
vim.o.ttyfast = true
-- vim.o.lazyredraw = true
vim.o.visualbell = true
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
-- vim.o.scrolloff    = 4
vim.o.ttimeoutlen = 0
vim.o.tw = 0
-- vim.o.re          = 1
vim.o.viewoptions = "cursor,folds,slash,unix"
vim.o.indentexpr = ""
vim.o.inccommand = "split"
vim.o.completeopt = "longest,noinsert,menuone,noselect,preview"
-- vim.opt.formatoptions:remove('tc')
-- vim.opt.shortmess:append('tc')
vim.opt.synmaxcol = 500
vim.opt.linespace = 6
-- vim.g.neoterm_autoscroll = 1
-- vim.g.notimeout = true
-- vim.g.noshowmode = true
-- vim.opt.updatetime = 50
vim.opt.fillchars = {
	vertleft = " ", vertright = " ", verthoriz = " ", stl = " ", stlnc = " ",
	vert = " ", -- 垂直分割线
	horiz = " ", -- 水平分割线
	horizup = " ", -- 上升的水平分割线
	horizdown = " ", -- 下降的水平分割线
	eob = " ", -- 空白处的 '~' 符号
}
-- vim.o.guicursor =
-- 	"n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"
-- Per-window status lines complete the lower edge of each panel.
vim.opt.laststatus = 2
vim.o.cmdheight = 0
vim.opt.messagesopt:append({
	maxheight = 10, -- Maximum expanded cmdline height, as a percentage of screen lines.
	timeout = 4000, -- Message window timeout in milliseconds.
})
require("vim._core.ui2").enable({
	enable = true, -- Whether to enable or disable the UI.
	msg = { -- Options related to the message module.
		---@type 'cmd'|'msg' Default message target, either in the
		---cmdline or in a separate ephemeral message window.
		---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
		---or table mapping |ui-messages| kinds and triggers to a target.
		targets = "cmd",
		dialog = { -- Options related to dialog window.
			height = 0.1, -- Maximum height.
		},
		msg = { -- Options related to msg window.
			height = 0.5, -- Maximum height.
		},
		pager = { -- Options related to message window.
			height = 1, -- Maximum height.
		},
	},
})

-- VSync uses the current monitor's refresh rate for animation timing.
-- Use 240 Hz for the focused timer and as a fallback when the rate is unknown.
vim.g.neovide_refresh_rate = 240
vim.g.neovide_refresh_rate_idle = 10 -- Unfocused window timer.
vim.g.neovide_cursor_vfx_mode = { "pixiedust", "sonicboom" }
-- vim.g.neovide_cursor_vfx_mode = "pixiedust"
vim.g.neovide_cursor_vfx_opacity = 200
vim.g.neovide_cursor_vfx_particle_lifetime = 1.0
vim.g.neovide_cursor_vfx_particle_highlight_lifetime = 1.0
vim.g.neovide_cursor_vfx_particle_density = 20
vim.g.neovide_cursor_vfx_particle_speed = 50
vim.g.neovide_cursor_animation_length = 0.25
vim.g.neovide_cursor_short_animation_length = 0.1
vim.g.neovide_cursor_trail_size = 0.35
vim.g.neovide_cursor_antialiasing = true
vim.g.neovide_cursor_animate_in_insert_mode = true
vim.g.neovide_cursor_animate_command_line = true
vim.g.neovide_hide_mouse_when_typing = true
vim.g.neovide_scroll_animation_length = 0.2

-- Niri blurs the window backdrop. Neovide handles floating windows.
local palette = require("darcula")
local glass = palette.glass
vim.g.neovide_theme = "dark"
-- The default Normal color fills the outer frame. Explicit backgrounds fill the editor.
vim.g.neovide_opacity = glass.editor_opacity
vim.g.neovide_normal_opacity = glass.frame_opacity
vim.g.neovide_window_blurred = true
vim.g.neovide_floating_blur = true
vim.g.neovide_floating_blur_amount_x = glass.blur
vim.g.neovide_floating_blur_amount_y = glass.blur
vim.g.neovide_floating_shadow = true
vim.g.neovide_floating_z_height = 4
vim.g.neovide_scale_factor = 1.0
vim.g.neovide_padding_left = 9
vim.g.neovide_padding_right = 9
vim.g.neovide_padding_top = 9
vim.g.neovide_padding_bottom = 9
vim.g.neovide_input_ime = true
vim.g.neovide_profiler = false
vim.g.neovide_cursor_smooth_blink = true
vim.g.neovide_position_animation_length = 0.45
vim.g.neovide_fullscreen = false
vim.g.neovide_floating_corner_radius = glass.radius
vim.g.neovide_text_contrast = 0.35
vim.g.neovide_underline_stroke_scale = 0.5
vim.g.neovide_progress_bar_enabled = true
vim.g.neovide_progress_bar_height = 5.0
vim.g.neovide_progress_bar_animation_speed = 200.0
vim.g.neovide_progress_bar_hide_delay = 0.2
vim.g.neovide_cursor_cell_color_fallback = true
-- vim.g.neovide_remember_window_size          = true
vim.g.neovide_float_transition_enabled = true -- 总开关 (默认 true)
vim.g.neovide_float_transition_spring = "bouncy" -- "smooth" 临界阻尼弹簧(默认) | "expo" 指数(与窗口位移一致) | "bouncy" 欠阻尼回弹(~20%过冲)
vim.g.neovide_float_transition_bounce_strength = 0.4 -- 0.0–0.5,默认 0.2
vim.g.neovide_float_transition_open_length = 0.25 -- 开启时长秒 (默认 0.2)
vim.g.neovide_float_transition_close_length = 0.10
vim.g.neovide_cursor_vfx_particle_size = 1.7

-- A blank padded border lets Neovide clip a single rounded surface.
-- A second outline drawn with box characters can show through the glass.
vim.o.winborder = vim.g.neovide and "solid" or "rounded"
vim.o.pumborder = vim.o.winborder
vim.o.pumblend = palette.blend
vim.o.winblend = palette.blend

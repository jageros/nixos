local wilder = require('wilder')
wilder.setup({
	modes = { ':', '/', '?' },
})
vim.api.nvim_command("silent! UpdateRemotePlugins") -- 需要载入一次py依赖 不然模糊过滤等失效
-- 设置source
wilder.set_option('pipeline', {
	wilder.branch(
	-- 当默认无输入时 展示15条历史记录
		{
			wilder.check(function(_, x) return vim.fn.empty(x) end),
			wilder.history(15)
		},
		-- 当输入时 展示所有匹配项(模糊匹配)
		wilder.cmdline_pipeline({
			fuzzy = 1,
			fuzzy_filter = wilder.vim_fuzzy_filter()
		}),
		-- pipeline for search
		wilder.search_pipeline()
	),
})

local gradient = { '#6897BB', '#6FAFBD', '#AFBF7E', '#B09D79', '#FFC66D' }

for i, fg in ipairs(gradient) do
	gradient[i] = wilder.make_hl('WilderGradient' .. i, 'Pmenu', { { a = 1 }, { a = 1 }, { foreground = fg } })
end

wilder.set_option('renderer', wilder.popupmenu_renderer(
	wilder.popupmenu_palette_theme({
		-- 'single', 'double', 'rounded' or 'solid'
		-- can also be a list of 8 characters, see :h wilder#popupmenu_palette_theme() for more details
		-- border = 'rounded',
		border = { " ", " ", " ", " ", " ", " ", " ", " " },
		max_height = '30%', -- max height of the palette
		min_height = '10%', -- set to the same as 'max_height' for a fixed height window
		min_width = '30%',
		prompt_position = 'top', -- 'top' or 'bottom' to set the location of the prompt
		reverse = 0,       -- set to 1 to reverse the order of the list, use in combination with 'prompt_position'
		highlights = {
			default = "NormalFloat",
			border = "FloatBorder",
			-- accent = "WilderAccent",
			-- selected_accent = "WilderSelectedAccent",
			gradient = gradient, -- must be set
		},
		highlighter = wilder.highlighter_with_gradient({
			wilder.basic_highlighter(), -- or wilder.lua_fzy_highlighter(),
		}),
		-- highlighter = wilder.basic_highlighter(),
		left = { ' ', wilder.popupmenu_devicons() }, -- 左侧加入icon
		right = { ' ', wilder.popupmenu_scrollbar() }, -- 右侧加入滚动条
	})
))
-- -- -- 设置高亮
-- vim.api.nvim_set_hl(0, 'WilderAccent', { fg = '#B4FF9F' })
-- vim.api.nvim_set_hl(0, 'WilderSelectedAccent', { fg = '#698b22', bg = '#B4FF9F' })

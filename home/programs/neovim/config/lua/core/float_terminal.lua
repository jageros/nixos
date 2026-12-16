-- Hide the window without interrupting the shell or its foreground job.
local api = vim.api
local M = {}
local buf, win

local function bounds()
	local columns, lines = vim.o.columns, vim.o.lines - vim.o.cmdheight
	local width = math.max(1, math.floor(columns * 0.82) - 2)
	local height = math.max(1, math.floor(lines * 0.72) - 2)
	return {
		relative = "editor",
		width = width,
		height = height,
		col = math.floor((columns - width - 2) / 2),
		row = math.floor((lines - height - 2) / 2),
	}
end

local function visible()
	return win and api.nvim_win_is_valid(win) and api.nvim_win_get_buf(win) == buf
end

function M.hide()
	if visible() then
		api.nvim_win_hide(win)
	end
	win = nil
end

function M.toggle(cwd)
	if visible() and api.nvim_win_get_tabpage(win) == api.nvim_get_current_tabpage() then
		M.hide()
		return
	end
	M.hide()
	local start = not (buf and api.nvim_buf_is_loaded(buf))
	if start then
		buf = api.nvim_create_buf(false, true)
	end
	win = api.nvim_open_win(buf, true, vim.tbl_extend("force", bounds(), {
		style = "minimal", border = vim.o.winborder, title = " 终端 ", title_pos = "center",
	}))
	vim.wo[win].winbar = ""
	vim.wo[win].winhighlight = "Normal:NormalFloat,NormalNC:NormalFloat"
	vim.wo[win].winblend = require("theme.darcula").blend
	if start then
		local term = buf
		local job = vim.fn.jobstart({ vim.o.shell }, {
			term = true,
			cwd = cwd,
			on_exit = vim.schedule_wrap(function()
				if api.nvim_buf_is_valid(term) then
					api.nvim_buf_delete(term, { force = true })
				end
			end),
		})
		if job <= 0 then
			api.nvim_buf_delete(term, { force = true })
			vim.notify("无法启动终端 " .. vim.o.shell, vim.log.levels.ERROR)
			return
		end
		vim.bo[buf].bufhidden = "hide"
	end
	-- Telescope may still be leaving its insert-mode prompt.
	vim.schedule(function()
		if win == api.nvim_get_current_win() and visible() then
			vim.cmd.startinsert()
		end
	end)
end

api.nvim_create_autocmd("VimResized", {
	group = api.nvim_create_augroup("NeovideFloatTerminal", { clear = true }),
	callback = function()
		if visible() then api.nvim_win_set_config(win, bounds()) end
	end,
})

return M

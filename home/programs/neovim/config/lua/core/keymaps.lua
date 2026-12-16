local mac = vim.fn.has("mac") == 1
local mac_gui = mac and vim.g.neovide

-- Let Kitty pass the editor shortcuts through, including its Ctrl+Shift+P prefix.
if vim.env.KITTY_WINDOW_ID and not vim.g.neovide then
	local group = vim.api.nvim_create_augroup("KittyEditorKeys", { clear = true })
	local function editor_flag(events, value)
		vim.api.nvim_create_autocmd(events, {
			group = group,
			callback = function()
				if #vim.api.nvim_list_uis() > 0 then
					vim.api.nvim_ui_send("\x1b]1337;SetUserVar=in_editor" .. value .. "\x07")
				end
			end,
		})
	end
	editor_flag({ "VimEnter", "UIEnter", "VimResume" }, "=MQ==")
	editor_flag({ "VimLeavePre", "VimSuspend" }, "")
end

if mac_gui then
	-- Without Meta, Neovide sends both Cmd-L and Option-Cmd-L as <D-l>.
	vim.g.neovide_input_macos_option_key_is_meta = "both"
end

-- Leave Super to Niri. Use Ctrl+Shift in Linux Neovide and in terminals, with
-- F2 followed by the same key for terminals that cannot encode those modifiers.
local shortcut_keys = {
	["<D-s>"] = "s", ["<D-w>"] = "w", ["<D-d>"] = "d",
	["<D-c>"] = "c", ["<D-x>"] = "x", ["<D-v>"] = "v", ["<D-a>"] = "a",
	["<D-z>"] = "z", ["<D-S-z>"] = "r", ["<D-/>"] = "/",
	["<D-f>"] = "f", ["<D-S-f>"] = "g", ["<D-S-o>"] = "o",
	["<M-D-t>"] = "t", ["<M-D-f>"] = "e",
	["<M-D-l>"] = "l", ["<M-C-D-i>"] = "p", -- Ctrl+Shift+I is Shift+Tab.
	["<D-b>"] = "b", ["<M-D-b>"] = "k",
	["<M-D-Left>"] = ",", ["<M-D-Right>"] = ".",
	["<M-C-D-->"] = "-", ["<M-C-D-Bslash>"] = "Bslash",
}

local function map(modes, key, action, opts)
	if mac or key == "<M-F12>" then
		vim.keymap.set(modes, key, action, opts)
	end
	if mac_gui then return end

	local suffix = shortcut_keys[key]
	if suffix then
		vim.keymap.set(modes, "<C-S-" .. suffix .. ">", action, opts)
		vim.keymap.set(modes, "<F2>" .. (suffix == "Bslash" and "<Bslash>" or suffix), action, opts)
	elseif key == "<M-F12>" then
		vim.keymap.set(modes, "<F12>", action, opts)
		-- iTerm2 also reports Option+F12 as F60.
		if mac then vim.keymap.set(modes, "<F60>", action, opts) end
	elseif key == "<D-LeftMouse>" then
		vim.keymap.set(modes, "<F2><LeftMouse>", action, opts)
	end
end

local normal = [[<C-\><C-n>]]
for arrow, direction in pairs({ Left = "h", Down = "j", Up = "k", Right = "l" }) do
	local function focus()
		local target = direction
		-- A tall tree can border both an editor and a terminal. Return to the
		-- last focused split when it is in the adjacent column.
		if direction == "l" and vim.bo.filetype == "NvimTree" then
			local prev = vim.fn.winnr("#")
			if prev > 0 and vim.fn.win_screenpos(prev)[2] == vim.fn.win_screenpos(vim.fn.winnr("l"))[2] then
				target = "p"
			end
		end
		return normal .. "<C-w>" .. target
	end
	local opts = { expr = true, desc = "Focus window " .. arrow:lower() }
	local modes = { "n", "i", "x", "t" }
	if mac then vim.keymap.set(modes, "<D-" .. arrow .. ">", focus, opts) end
	if not mac_gui then
		vim.keymap.set(modes, "<S-" .. arrow .. ">", focus, opts)
	end
end

-- Follow the current window's jumplist across files.
local modes = { "n", "i", "x" }
-- F4 is reserved for Rime's schema menu.
vim.keymap.set("n", "<F3>", "<Cmd>Lspsaga outline<CR>", { desc = "Toggle document outline" })
vim.keymap.set("n", "<F6>", function()
	if require("diffview.lib").get_current_view() then
		vim.cmd.DiffviewClose()
	else
		vim.cmd.DiffviewOpen()
	end
end, { desc = "Toggle Git diff and conflict editor" })
vim.api.nvim_create_autocmd("FileType", {
	pattern = "markdown",
	callback = function(event)
		vim.keymap.set("n", "<F5>", function()
			if require("livepreview").is_running() then
				vim.cmd("LivePreview close")
			elseif vim.fn.filereadable(vim.api.nvim_buf_get_name(0)) == 1 then
				vim.cmd("LivePreview start")
			else
				vim.notify("请先保存 Markdown 文件", vim.log.levels.INFO)
			end
		end, { buffer = event.buf, desc = "Toggle Markdown browser preview" })
	end,
})

map(modes, "<M-D-Left>", normal .. "<C-o>", { desc = "Jump back" })
map(modes, "<M-D-Right>", normal .. "<C-i>", { desc = "Jump forward" })

map(modes, "<M-D-l>", "<Cmd>Format<CR>", { desc = "Format code" })

map(modes, "<M-C-D-i>", function()
	if vim.bo.buftype ~= "" or not vim.bo.modifiable then return end

	-- gopls adds missing packages when organizing imports. TS has a dedicated action.
	local kind = vim.bo.filetype == "go" and "source.organizeImports" or "source.addMissingImports"
	vim.lsp.buf.code_action({
		context = { only = { kind }, diagnostics = {} },
		filter = function(action)
			return not action.disabled
		end,
		apply = true,
	})
end, { desc = "Add missing imports" })

local window_modes = { "n", "i", "x", "t" }
map(window_modes, "<M-D-t>", normal .. "<Cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })
local function close_picker()
	if vim.bo.filetype ~= "TelescopePrompt" then return end
	local prompt = vim.api.nvim_get_current_buf()
	local title = require("telescope.actions.state").get_current_picker(prompt).prompt_title
	require("telescope.actions").close(prompt)
	return title
end

local function project_root()
	return require("project").get_project_root() or vim.fn.getcwd()
end

local function search(picker)
	return function()
		close_picker()
		if vim.bo.buftype == "terminal" then
			require("core.float_terminal").hide()
		end
		if picker == "current_buffer_fuzzy_find" then
			if vim.bo.filetype == "NvimTree" then vim.cmd.wincmd("l") end
			require("telescope.builtin").current_buffer_fuzzy_find()
		else
			require("telescope.builtin")[picker]({ cwd = project_root() })
		end
	end
end

map(modes, "<D-f>", search("current_buffer_fuzzy_find"), { desc = "Find in current file" })
map(window_modes, "<D-S-f>", search("live_grep"), { desc = "Search project contents" })
map(window_modes, "<D-S-o>", search("find_files"), { desc = "Find project files" })
map(window_modes, "<M-F12>", function()
	close_picker()
	require("core.float_terminal").toggle(project_root())
end, { desc = "Toggle floating terminal" })

map(window_modes, "<M-D-f>", function()
	local title = close_picker()
	if title == "File Browser" or title == "Folder Browser" then return end
	require("telescope").extensions.file_browser.file_browser()
end, { desc = "Toggle file browser" })

local function split_editor(command)
	return function()
		if vim.bo.filetype == "NvimTree" then
			vim.cmd.wincmd("l")
		end
		if vim.bo.filetype ~= "NvimTree" and vim.api.nvim_win_get_config(0).relative == "" then
			vim.cmd(command)
		end
	end
end

map(window_modes, "<M-C-D-->", split_editor("belowright split"), { desc = "Split below" })
-- The same key can produce a backslash or a Chinese enumeration comma.
for _, key in ipairs({ "<M-C-D-Bslash>", "<M-C-D-、>" }) do
	map(window_modes, key, split_editor("belowright vsplit"), { desc = "Split right" })
end

local function previous_file(current)
	local alternate = vim.fn.bufnr("#")
	local recent
	for _, info in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
		local buf = info.bufnr
		if buf ~= current and vim.bo[buf].buftype == "" and (info.name ~= "" or info.changed == 1) then
			if buf == alternate then
				return buf
			end
			if not recent or info.lastused >= recent.lastused then
				recent = info
			end
		end
	end
	return recent and recent.bufnr
end

local function save_file()
	local ok, err
	if vim.api.nvim_buf_get_name(0) == "" then
		local path = vim.fn.input({ prompt = "另存为 ", completion = "file" })
		if path == "" then
			return false
		end
		ok, err = pcall(vim.cmd.saveas, { args = { path } })
	else
		ok, err = pcall(vim.cmd.write)
	end
	if not ok then
		vim.notify(tostring(err), vim.log.levels.ERROR)
	end
	return ok and not vim.bo.modified
end

map(modes, "<D-s>", function()
	if vim.bo.buftype == "" then save_file() end
end, { desc = "Save current file" })

local function close_file()
	if vim.bo.buftype ~= "" or vim.api.nvim_win_get_config(0).relative ~= "" then
		return
	end
	local buf = vim.api.nvim_get_current_buf()
	local shared = #vim.fn.win_findbuf(buf) > 1
	local discard = false
	if vim.bo.modified then
		local name = vim.fn.expand("%:t")
		local message = ("是否保存对「%s」的修改？"):format(name ~= "" and name or "未命名")
		local skip = shared and "仅关闭此视图，保留修改(&K)" or "不保存(&D)"
		local choice = vim.fn.confirm(message, "保存(&S)\n" .. skip .. "\n取消(&C)", 3)
		if choice == 1 then
			if not save_file() then return end
		elseif choice == 2 then
			discard = not shared
		else
			return
		end
	end

	-- Switch first so deleting a buffer never takes its split or the tree with it.
	if vim.api.nvim_get_current_buf() ~= buf then return end
	vim.cmd.stopinsert()
	local target = previous_file(buf)
	if shared and not target then
		vim.cmd.close()
		return
	end
	vim.cmd(target and ("hide buffer " .. target) or "hide enew")
	if vim.api.nvim_buf_is_valid(buf) and #vim.fn.win_findbuf(buf) == 0 then
		vim.api.nvim_buf_delete(buf, { force = discard })
	end
end

map(modes, "<D-w>", close_file, { desc = "Close file and return to previous buffer" })

-- With no selection, copy or cut the current line to the system clipboard.
map("n", "<D-c>", [["+yy]], { desc = "Copy line" })
map("i", "<D-c>", [[<C-\><C-o>"+yy]], { desc = "Copy line" })
map("v", "<D-c>", [["+ygv]], { desc = "Copy selection" })
map("n", "<D-x>", [["+dd]], { desc = "Cut line" })
map("i", "<D-x>", [[<C-\><C-o>"+dd]], { desc = "Cut line" })
map("v", "<D-x>", function()
	-- Stay at the cut position even when it is just past the end of a line.
	return vim.fn.mode() == "v" and [["+c]] or [["+d]]
end, { expr = true, desc = "Cut selection" })

-- Visual P keeps the clipboard intact. Replace the placeholder line in an empty buffer.
map("n", "<D-v>", function()
	local empty = vim.fn.line("$") == 1 and vim.api.nvim_get_current_line() == ""
	return empty and [[V"+P]] or [["+P]]
end, { expr = true, desc = "Paste" })
map("v", "<D-v>", [["+P]], { desc = "Paste over selection" })
map("i", "<D-v>", "<C-g>u<C-r><C-o>+<C-g>u", { desc = "Paste" })
map({ "c", "t" }, "<D-v>", function()
	vim.api.nvim_paste(vim.fn.getreg("+"), true, -1)
end, { desc = "Paste" })

map({ "n", "i", "v" }, "<D-a>", normal .. "ggVG", { desc = "Select all" })
map({ "n", "v" }, "<D-z>", normal .. "u", { desc = "Undo" })
map({ "n", "v" }, "<D-S-z>", normal .. "<C-r>", { desc = "Redo" })
map("i", "<D-z>", "<C-g>u<C-o>u", { desc = "Undo" })
map("i", "<D-S-z>", "<C-g>u<C-o><C-r>", { desc = "Redo" })

-- Reuse Neovim's language-aware comment operator and keep the selection for a second toggle.
local comment = { remap = true, desc = "Toggle comment" }
map("n", "<D-/>", "gcc", comment)
map("i", "<D-/>", "<C-o>gcc", comment)
map("v", "<D-/>", "gcgv", comment)

-- Telescope jumps to a single result and offers a picker for multiple matches.
local function jump_to(picker, mouse)
	return function()
		if vim.fn.mode() == "i" then
			vim.cmd.stopinsert()
		elseif vim.fn.mode() ~= "n" then
			vim.cmd.normal({ args = { vim.keycode("<Esc>") }, bang = true })
		end
		if mouse then
			local pos = vim.fn.getmousepos()
			if pos.winid == 0 or pos.line == 0 or pos.column == 0 then return end
			local buf = vim.api.nvim_win_get_buf(pos.winid)
			if vim.bo[buf].buftype ~= "" then return end
			local line = vim.api.nvim_buf_get_lines(buf, pos.line - 1, pos.line, false)[1]
			if not line or pos.column > #line then return end
			vim.api.nvim_set_current_win(pos.winid)
			vim.api.nvim_win_set_cursor(pos.winid, { pos.line, pos.column - 1 })
		end
		if vim.bo.buftype ~= "" then return end
		require("telescope.builtin")[picker]({ file_ignore_patterns = {} })
	end
end

map(modes, "<D-b>", jump_to("lsp_definitions"), { desc = "Go to definition" })
map(modes, "<M-D-b>", jump_to("lsp_implementations"), { desc = "Go to implementation" })
map(modes, "<D-LeftMouse>", jump_to("lsp_definitions", true), { desc = "Go to clicked definition" })
map(modes, "<D-LeftRelease>", "<Nop>", { desc = "Keep the definition focused" })

-- Duplicate below without using the clipboard or any yank registers.
vim.keymap.set("n", "<Plug>(duplicate-line-below)", function()
	if vim.bo.buftype ~= "" or not vim.bo.modifiable then return end
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	vim.fn.append(row, vim.api.nvim_get_current_line())
	vim.api.nvim_win_set_cursor(0, { row + 1, col })
end, { desc = "Duplicate line below" })
map("n", "<D-d>", "<Plug>(duplicate-line-below)", { desc = "Duplicate line below" })
map("i", "<D-d>", [[<C-g>u<C-\><C-o><Plug>(duplicate-line-below)<C-g>u]], { desc = "Duplicate line below" })
map("v", "<D-d>", function()
	if vim.bo.buftype ~= "" or not vim.bo.modifiable then return end
	local start, finish = vim.fn.getpos("v"), vim.fn.getpos(".")
	local lines = vim.fn.getregion(start, finish, { type = vim.fn.mode() })
	local last = math.min(start[2], finish[2]) + #lines - 1
	vim.cmd.normal({ args = { vim.keycode("<Esc>") }, bang = true })
	vim.fn.append(last, lines)
	-- Keep the copy selected so the next Cmd-D repeats the same block.
	vim.api.nvim_win_set_cursor(0, { last + 1, 0 })
	vim.cmd.normal({ args = { "V" }, bang = true })
	vim.api.nvim_win_set_cursor(0, { last + #lines, 0 })
end, { desc = "Duplicate selection below" })

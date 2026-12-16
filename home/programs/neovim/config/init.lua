require("core.options")
require("core.keymaps")
require("plugins")

-- Apply the colorscheme after plugin setup so our highlights win.
vim.opt.termguicolors = true
if vim.g.neovide then
	vim.opt.winhighlight:append("Normal:DarculaEditor")
end
vim.cmd.colorscheme("darcula")
require("core.commands")

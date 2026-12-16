-- Home Manager owns the seed. Lazy needs a writable lockfile for updates.
local seed = vim.fn.stdpath("config") .. "/lazy-lock.json"
local data = table.concat(vim.fn.readfile(seed), "\n")
local state = vim.fn.stdpath("state")
local lockfile = state .. "/lazy-lock-" .. vim.fn.sha256(data):sub(1, 16) .. ".json"
if not vim.uv.fs_stat(lockfile) then
	vim.fn.mkdir(state, "p")
	assert(vim.uv.fs_copyfile(seed, lockfile))
end

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	local revision = vim.json.decode(data)["lazy.nvim"].commit
	local output = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--no-checkout",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
	assert(vim.v.shell_error == 0, output)
	output = vim.fn.system({ "git", "-C", lazypath, "checkout", "--detach", revision })
	assert(vim.v.shell_error == 0, output)
end
vim.opt.rtp:prepend(lazypath)

-- Keep the startup sequence explicit. Lazy handlers remain on individual specs.
local syntax = require("plugins.syntax")
local navigation = require("plugins.navigation")
local ui = require("plugins.ui")
local editor = require("plugins.editor")
local completion = require("plugins.completion")

require("lazy").setup({
	syntax.specs,
	navigation.specs,
	ui.specs,
	editor.specs,
	completion.specs,
	require("plugins.lsp"),
	require("plugins.frontend"),
	require("plugins.debug"),
	require("plugins.git"),
	require("plugins.markdown"),
}, {
	lockfile = lockfile,
	ui = { border = vim.o.winborder, backdrop = 100 },
})

-- Configure the eager plugins in order, once the language servers are registered.
require("lsp")
syntax.setup()
navigation.setup()
ui.setup()
require("guihua.maps").setup()
editor.setup()
completion.setup()

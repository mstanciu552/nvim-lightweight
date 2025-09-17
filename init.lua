local fn = vim.fn
local execute = vim.api.nvim_command
local globals = require("globals")

vim.g.mapleader = " "

local config = {
	"plugins",
	"general",
	"keybindings",
	"config.cmp",
	"config.nvimtree",
	"config.lua_line",
	"config.telescope",
	-- "config.treesitter",
	"config.lspinstaller",
	"utils.autocmds",
	"lsp",
}

if globals.lsp_matlab then
	table.insert(config, "config.matlab")
end

if globals.bufferline then
	table.insert(config, "config.bufferline")
end

if globals.which_key then
	table.insert(config, "config.which-key")
end

if globals.theme ~= false then
	table.insert(config, "highlights")
end

if globals.colorscheme == "catppuccin" then
	table.insert(config, "config.catppuccin")
end

if globals.colorscheme == "github" then
	table.insert(config, "config.github-theme")
end

for _, config_path in ipairs(config) do
	local ok, cf = pcall(require, config_path)
	if ok then
		cf.config()
	else
		print(config_path)
	end
end

-- @Packer: git clone --depth 1 https://github.com/wbthomason/packer.nvim ~/.local/share/nvim/site/pack/packer/start/packer.nvim
local globals = require("globals")
local fn = vim.fn

local M = {}

function M.config()
	-- Automatically install packer
	local install_path = fn.stdpath("data") .. "/site/pack/packer/start/packer.nvim"
	if fn.empty(fn.glob(install_path)) > 0 then
		PACKER_BOOTSTRAP = fn.system({
			"git",
			"clone",
			"--depth",
			"1",
			"https://github.com/wbthomason/packer.nvim",
			install_path,
		})
		vim.notify("Installing packer...close and reopen Neovim...")
		vim.cmd([[packadd packer.nvim]])
	end

	require("config.packer_opts").config()
	return require("packer").startup(function(use)
		use("wbthomason/packer.nvim")
		use({
			"kyazdani42/nvim-tree.lua",
			requires = "kyazdani42/nvim-web-devicons",
		})

		use("EdenEast/nightfox.nvim")
		use("folke/tokyonight.nvim")
		use("rebelot/kanagawa.nvim")
		use("andersevenrud/nordic.nvim")

		use({
			"nvim-telescope/telescope.nvim",
			requires = { { "nvim-lua/plenary.nvim" } },
		})

		use({
			"nvim-treesitter/nvim-treesitter",
			run = ":TSUpdate",
		})

		use({ "neovim/nvim-lspconfig" })
		use("williamboman/nvim-lsp-installer")
    use("lukas-reineke/lsp-format.nvim")
		use({
			"hrsh7th/nvim-cmp",
			requires = {
				"hrsh7th/cmp-buffer",
				"hrsh7th/cmp-nvim-lsp",
				"hrsh7th/cmp-nvim-lua",
				"hrsh7th/cmp-path",
				"lukas-reineke/cmp-rg",
				"mstanciu552/cmp-octave",
				"mstanciu552/cmp-matlab",
			},
		})
    use("onsails/lspkind-nvim")

		use({
			"NTBBloodbath/galaxyline.nvim",
			branch = "main",
			disable = true,
		})

		use({ "nvim-lualine/lualine.nvim" })

		use({ "akinsho/bufferline.nvim", requires = "kyazdani42/nvim-web-devicons" })
		use("L3MON4D3/LuaSnip")
		use("saadparwaiz1/cmp_luasnip")
		use("martinsione/darkplus.nvim")


		use("tpope/vim-fugitive")
		use({ "echasnovski/mini.nvim" })


		if PACKER_BOOTSTRAP then
			require("packer").sync()
		end
	end)
end
return M

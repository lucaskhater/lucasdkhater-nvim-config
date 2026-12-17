-- Install packer automatically on a fresh machine
local ensure_packer = function()
	local fn = vim.fn
	local install_path = fn.stdpath('data') .. '/site/pack/packer/start/packer.nvim'
	if fn.empty(fn.glob(install_path)) > 0 then
		fn.system({ 'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path })
		vim.cmd [[packadd packer.nvim]]
		return true
	end
	return false
end

local packer_bootstrap = ensure_packer()
-- init.lua reads this to skip plugin settings while the plugins are being installed
vim.g.packer_bootstrap = packer_bootstrap

return require('packer').startup(function(use)
	use 'wbthomason/packer.nvim'

	-- Colorschemes
	use 'Mofiqul/dracula.nvim'
	use 'shaunsingh/nord.nvim'
	use 'AlexvZyl/nordic.nvim'
	use { 'catppuccin/nvim', as = 'catppuccin' }
	use 'Mofiqul/vscode.nvim'
	use 'olimorris/onedarkpro.nvim'
	use 'ellisonleao/gruvbox.nvim'
	use 'rebelot/kanagawa.nvim'
	use 'EdenEast/nightfox.nvim'

	-- UI
	use 'nvim-tree/nvim-tree.lua'
	use 'nvim-tree/nvim-web-devicons'
	use 'nvim-lualine/lualine.nvim'
	use 'lukas-reineke/indent-blankline.nvim'

	-- Editing
	use 'windwp/nvim-autopairs'

	-- Treesitter: pinned to the "master" branch, the one this config is written for.
	-- The plugin's default branch is now "main", a rewrite where
	-- require('nvim-treesitter.configs') no longer exists.
	-- The run function keeps the installed parsers in sync with the plugin after each update
	-- (it also works on a first install, where the :TSUpdate command doesn't exist yet).
	use {
		'nvim-treesitter/nvim-treesitter',
		branch = 'master',
		run = function()
			require('nvim-treesitter.install').update({ with_sync = true })()
		end,
	}

	-- Telescope
	use { 'nvim-telescope/telescope.nvim', requires = { 'nvim-lua/plenary.nvim' } }

	-- LSP + completion
	use 'williamboman/mason.nvim'
	use 'neovim/nvim-lspconfig'
	use 'hrsh7th/nvim-cmp'
	use 'hrsh7th/cmp-nvim-lsp'
	use 'hrsh7th/cmp-path'
	use 'nvimdev/lspsaga.nvim'

	-- Markdown preview (loaded only for markdown files)
	use {
		'iamcco/markdown-preview.nvim',
		run = 'cd app && npm install',
		ft = { 'markdown' },
	}

	if packer_bootstrap then
		require('packer').sync()
	end
end)

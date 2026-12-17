-- Leader keys must be set before any plugin or keymap is loaded
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require('core.base')
require('core.plugins')

if vim.g.packer_bootstrap then
	-- First start on a new machine: packer is installing the plugins now.
	-- Their settings would fail until they exist, so skip them this time.
	vim.api.nvim_create_autocmd('User', {
		pattern = 'PackerComplete',
		callback = function()
			print('Plugins installed. Restart Neovim to finish setup.')
		end,
	})
else
	require('core.plugin_config')
end

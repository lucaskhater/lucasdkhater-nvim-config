local state_file = vim.fn.stdpath('data') .. '/transparent_state'
local f = io.open(state_file, 'r')
if f then
    vim.g.transparent = (f:read('*l') == 'true')
    f:close()
else
    vim.g.transparent = true
end

require('core.plugin_config.gruvbox')
require('core.plugin_config.nightfox')
require('core.plugin_config.dracula')
require('core.plugin_config.vscode')
require('core.plugin_config.onedarkpro')
require('core.plugin_config.kanagawa')
require('core.plugin_config.catppuccin')
require('core.plugin_config.nordic')
require('core.plugin_config.nord')
require('core.plugin_config.lualine')
require('core.plugin_config.nvim-tree')
require('core.plugin_config.nvim-autopairs')
require('core.plugin_config.tree-sitter')
require('core.plugin_config.nvim-telescope')
require('core.plugin_config.indentline')
require('core.plugin_config.lsp')
require("core.plugin_config.cmp")
require('core.plugin_config.lpsaga')
require('core.plugin_config.markdown')
require('core.plugin_config.transparency')

vim.cmd('colorscheme carbonfox')

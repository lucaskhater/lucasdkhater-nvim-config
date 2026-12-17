local builtin = require('telescope.builtin')

vim.keymap.set('n', '<c-p>', builtin.find_files, {})
vim.keymap.set('n', '<Space><Space>', builtin.live_grep, {})
vim.keymap.set('n', '<Space>of', builtin.oldfiles, {})
vim.keymap.set('n', '<Space>fh', builtin.help_tags, {})

vim.keymap.set('n', '<Space>gf', function()
  builtin.live_grep({
    search_dirs = { vim.fn.expand('%:p') },
    prompt_title = 'Live Grep (current file)',
  })
end, {})

local theme_configs = {
	'gruvbox', 'nightfox', 'dracula', 'vscode', 'onedarkpro',
	'kanagawa', 'catppuccin', 'nordic', 'nord',
}

local function toggle_transparency()
	vim.g.transparent = not vim.g.transparent

	-- Remember the choice for the next session
	local f = io.open(vim.fn.stdpath('data') .. '/transparent_state', 'w')
	if f then
		f:write(tostring(vim.g.transparent))
		f:close()
	end

	-- Re-run each theme's setup() so it picks up the new flag
	for _, name in ipairs(theme_configs) do
		local mod = 'core.plugin_config.' .. name
		package.loaded[mod] = nil
		pcall(require, mod)
	end

	-- Re-apply the current colorscheme
	vim.cmd.colorscheme(vim.g.colors_name)

	vim.notify('Transparent background: ' .. (vim.g.transparent and 'ON' or 'OFF'))
end

vim.keymap.set('n', '<leader>tt', toggle_transparency, { desc = 'Toggle transparent background' })

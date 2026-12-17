require("lspsaga").setup({
	ui = {
		border = "rounded",
	},
	symbol_in_winbar = {
		enable = false,
	},
	lightbulb = {
		enable = false,
	},
})

-- Transparent Lspsaga popups, only when transparency is on (<leader>tt)
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		if vim.g.transparent then
			vim.api.nvim_set_hl(0, "SagaNormal", { bg = "none" })
			vim.api.nvim_set_hl(0, "SagaBorder", { bg = "none" })
		end
	end,
})

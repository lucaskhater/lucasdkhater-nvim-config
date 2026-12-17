vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.termguicolors = true

-- A single setup() call: each call resets nvim-tree to its defaults,
-- so options split across several calls are lost.
require("nvim-tree").setup {
	hijack_netrw = true,
	disable_netrw = true,
	sync_root_with_cwd = true,
	respect_buf_cwd = true,

	-- Show git-ignored files too (marked ◌). Press I in the tree to hide/show them.
	filters = {
		git_ignored = false,
	},

	renderer = {
		icons = {
			glyphs = {
				git = {
					unstaged  = "✗", -- file modified but not staged
					staged    = "✓", -- file added to stage (git add)
					unmerged  = "", -- merge conflict
					renamed   = "➜", -- renamed in git
					untracked = "★", -- brand new file
					deleted   = "", -- deleted from disk
					ignored   = "◌", -- ignored via .gitignore
				},
			},
		},
	},

	on_attach = function(bufnr)
		local api = require("nvim-tree.api")

		local function opts(desc)
			return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
		end

		-- default mappings
		api.config.mappings.default_on_attach(bufnr)

		-- custom override: C = change root to node
		vim.keymap.set('n', 'C', api.tree.change_root_to_node, opts("CD"))
	end,
}

-- <C-n>: jump between the tree and the editor
vim.keymap.set('n', '<C-n>', function()
	if vim.bo.filetype == "NvimTree" then
		vim.cmd("wincmd p")
	else
		require("nvim-tree.api").tree.focus()
	end
end, { noremap = true, silent = true })

-- Open the tree on startup, then put the cursor back in the editor
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		require("nvim-tree.api").tree.open()
		vim.cmd("wincmd p")
	end,
})

require'nvim-treesitter.configs'.setup {
  -- A list of parser names, or "all"
	ensure_installed = {
		-- your core stack
		"asm",
		"c", "cpp",
		"rust",
		"python",
		"zig",
		"haskell",
        "vhdl",

		-- vim-related
		"lua",
		"vim", "vimdoc",

		-- common stable languages
		"bash",
		"json",
		"yaml",
		"toml",
		"html", "css",
		"javascript", "typescript",
		"markdown", "markdown_inline",
		"query",   -- for treesitter queries
	},

	-- Install parsers synchronously (only applied to `ensure_installed`)
	sync_install = false,
	auto_install = true,
	highlight = {
		enable = true,
	},
	indent = {
		enable = true,
	},
}

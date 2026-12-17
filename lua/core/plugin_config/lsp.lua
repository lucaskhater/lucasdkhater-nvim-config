-- Uses Neovim's built-in LSP setup (vim.lsp.config / vim.lsp.enable, Neovim 0.11+).
-- nvim-lspconfig still provides the default settings for each server; the old
-- require('lspconfig').xxx.setup() style is deprecated and printed a warning.

-- Mason: installs language servers and adds them to PATH
require("mason").setup()

-- =========================
-- Settings shared by every server
-- =========================
vim.lsp.config("*", {
	capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

-- =========================
-- Per-server settings (only what differs from nvim-lspconfig's defaults)
-- =========================

-- Haskell (HLS with Fourmolu + HLint)
vim.lsp.config("hls", {
	filetypes = { "haskell", "lhaskell" },
	settings = {
		haskell = {
			formattingProvider = "fourmolu", -- or "ormolu"
			checkParents = "CheckOnSave",
			checkProject = true,
			plugin = {
				hlint = { globalOn = true },
				fourmolu = { globalOn = true },
			},
		},
	},
})

-- VHDL: the project root is the folder containing vhdl_ls.toml, or else the git root
vim.lsp.config("vhdl_ls", {
	root_markers = { "vhdl_ls.toml", ".vhdl_ls.toml", ".git" },
})

vim.lsp.enable({
	"rust_analyzer", -- Rust
	"clangd",        -- C/C++
	"pyright",       -- Python
	"zls",           -- Zig
	"hls",           -- Haskell
	"vhdl_ls",       -- VHDL
})

-- =========================
-- Format on save (toggle with <leader>tf)
-- =========================
local format_on_save = true

vim.keymap.set("n", "<leader>tf", function()
	format_on_save = not format_on_save
	print("Format on save " .. (format_on_save and "enabled" or "disabled"))
end, { desc = "Toggle format on save" })

-- =========================
-- Keymaps and formatting, set up each time a server attaches to a buffer
-- =========================
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
	callback = function(args)
		local bufnr = args.buf
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		local opts = { buffer = bufnr, noremap = true, silent = true }

		-- Lspsaga keymaps
		vim.keymap.set("n", "K", "<cmd>Lspsaga hover_doc<CR>", opts)                -- hover docs
		vim.keymap.set("n", "gd", "<cmd>Lspsaga peek_definition<CR>", opts)         -- peek definition
		vim.keymap.set("n", "gr", "<cmd>Lspsaga finder<CR>", opts)                  -- definitions + references
		vim.keymap.set("n", "gi", "<cmd>Lspsaga goto_implementation<CR>", opts)     -- implementations
		vim.keymap.set("n", "<leader>rn", "<cmd>Lspsaga rename<CR>", opts)          -- rename
		vim.keymap.set("n", "<leader>ca", "<cmd>Lspsaga code_action<CR>", opts)     -- code actions

		-- Diagnostics
		vim.keymap.set("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", opts)
		vim.keymap.set("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", opts)
		vim.keymap.set("n", "<leader>e", "<cmd>Lspsaga show_line_diagnostics<CR>", opts)
		vim.keymap.set("n", "<leader>d", "<cmd>Telescope diagnostics<CR>", opts)    -- project diagnostics

        -- Folding
        if client and client:supports_method("textDocument/foldingRange") then
            local win = vim.api.nvim_get_current_win()
            vim.wo[win][0].foldmethod = "expr"
            vim.wo[win][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
        end
        vim.keymap.set("n", "<leader>zc", function()
            vim.lsp.foldclose("comment", vim.api.nvim_get_current_win())
        end, opts)

		-- One format-on-save hook per buffer, even if several servers attach to it
		if client and client:supports_method("textDocument/formatting") then
			vim.api.nvim_create_autocmd("BufWritePre", {
				group = vim.api.nvim_create_augroup("user_lsp_format_" .. bufnr, { clear = true }),
				buffer = bufnr,
				callback = function()
					if format_on_save then
						vim.lsp.buf.format({ bufnr = bufnr, async = false })
					end
				end,
			})
		end
	end,
})

vim.api.nvim_create_autocmd("LspNotify", {
    group = vim.api.nvim_create_augroup("user_lsp_fold_comments", { clear = true }),
    callback = function(args)
        if args.data.method == "textDocument/didOpen" then
            vim.lsp.foldclose("comment", vim.fn.bufwinid(args.buf))
        end
    end,
})

-- =========================
-- Diagnostics toggle (<leader>td)
-- =========================
vim.keymap.set("n", "<leader>td", function()
	local enable = not vim.diagnostic.is_enabled()
	vim.diagnostic.enable(enable)
	print("Diagnostics " .. (enable and "enabled" or "disabled"))
end, { desc = "Toggle diagnostics" })

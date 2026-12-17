local cmp = require("cmp")

cmp.setup({
  window = {
    completion = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },

  formatting = {
    format = function(entry, vim_item)
      -- Limit width
      local max_width = 40
      -- count characters, not bytes, so accented/unicode names aren't cut in half
      if vim.fn.strchars(vim_item.abbr) > max_width then
        vim_item.abbr = vim.fn.strcharpart(vim_item.abbr, 0, max_width) .. "…"
      end
      return vim_item
    end,
  },
  mapping = {
    ["<C-Space>"] = cmp.mapping.complete(), -- manually trigger completion
    -- Enter only accepts a suggestion you selected with Tab; otherwise it inserts
    -- a newline. (select = true accepted the first suggestion on every Enter.)
    ["<CR>"]      = cmp.mapping.confirm({ select = false }),
    ["<Tab>"]     = cmp.mapping.select_next_item(),
    ["<S-Tab>"]   = cmp.mapping.select_prev_item(),
  },

  sources = {
    { name = "nvim_lsp" }, -- completions from your LSP servers
    { name = "path" },     -- filesystem path completions
  },
})


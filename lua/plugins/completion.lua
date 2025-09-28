-- OLD: minimal cmp setup (ok) but verify nvim_lsp is present & first
-- return { "hrsh7th/nvim-cmp", config = function() ... end }

-- NEW: ensure cmp-nvim-lsp is installed, set sources, and add a manual trigger (Ctrl-Space)
return {
  "hrsh7th/nvim-cmp",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",   -- reason: LSP source for cmp
    "L3MON4D3/LuaSnip",
  },
  config = function()
    local cmp = require("cmp")
    vim.o.completeopt = "menu,menuone,noselect"

    cmp.setup({
      snippet = { expand = function(args) require("luasnip").lsp_expand(args.body) end },
      mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),                       -- reason: force popup
        ["<CR>"]      = cmp.mapping.confirm({ select = true }),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp", priority = 1000 },                       -- reason: show LSP items (std::cmp)
        { name = "luasnip",  priority = 750  },
        { name = "buffer",   priority = 500  },
      }),
      formatting = {
        format = function(entry, item)
          local menu = { nvim_lsp = "[LSP]", luasnip = "[Snip]", buffer = "[Buf]" }
          item.menu = menu[entry.source.name]
          return item
        end,
      },
    })
  end,
}

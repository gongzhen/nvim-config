-- OLD (deprecated lspconfig.setup or mixing helpers)
-- local lspconfig    = require("lspconfig")
-- local capabilities = require("cmp_nvim_lsp").default_capabilities()
-- lspconfig.rust_analyzer.setup({ capabilities = capabilities, ... })

-- Keep NvChad defaults
require("nvchad.configs.lspconfig").defaults()

-- NEW: define server config via Neovim 0.11 API, then enable
local capabilities = require("cmp_nvim_lsp").default_capabilities() -- reason: feed LSP items to nvim-cmp

-- Register per-server options
vim.lsp.config("rust_analyzer", {
  capabilities = capabilities,
  settings = {
    ["rust-analyzer"] = {
      cargo = { allFeatures = true, autoreload = true },
      completion = { autoself = true, autoimport = { enable = true } },
      checkOnSave = true,
      check = {
        command = "clippy",
        extraArgs = {"--no-deps"},
      },
    },
  },
})

-- If you also want html/css:
vim.lsp.config("html",  { capabilities = capabilities })
vim.lsp.config("cssls", { capabilities = capabilities })

-- Enable the servers (underscore name!)
vim.lsp.enable({ "rust_analyzer", "html", "cssls" })

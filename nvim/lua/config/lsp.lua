-- ~/.config/nvim/lua/config/lsp.lua

-- Mason
require("mason").setup()

require("mason-lspconfig").setup({
  ensure_installed = {
    "ts_ls",
    "gopls",
    "html",
    "cssls",
    "jsonls",
    "rust_analyzer",
  },
})

-- capacidades para autocompletado (cmp)
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

-- configurar servidores con la NUEVA API
local servers = {
  ts_ls = {},
  gopls = {},
  html = {},
  cssls = {},
  jsonls = {},
}

for server, config in pairs(servers) do
  config.capabilities = capabilities
  vim.lsp.config(server, config)
end


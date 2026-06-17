-- ~/.config/nvim/init.lua
require("config.lazy")
require("config.lsp")
require("config.cmp")
require("config.keymaps")

vim.opt.list = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.relativenumber = true
vim.opt.whichwrap = "b,s,<,>,[,]"


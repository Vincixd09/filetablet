vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Guardar" })
vim.keymap.set("n", "<leader>q", "<cmd>q<cr>", { desc = "Salir" })
vim.keymap.set("n", "<leader>qq", "<cmd>q!<cr>", { desc = "Forzando Salida" })
vim.keymap.set("n", "<leader>ee", ":e ", { desc = "Crear archivo" })
vim.keymap.set("n", "<leader>z", "<cmd>undo<cr>", { desc = "Deshacer" })

vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Buscar archivos" })
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Buscar texto" })

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "References" })
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover" })

vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

vim.keymap.set(
  "n",
  "<leader>xx",
  "<cmd>Trouble diagnostics toggle<cr>",
  { desc = "Diagnostics (Trouble)" }
)

vim.keymap.set(
  "n",
  "<leader>f",
  function()
    vim.lsp.buf.format({ async = true })
  end,
  { desc = "Formatear archivo" }
)

vim.keymap.set("n", "<leader>tt", function()
  require("neotest").run.run()
end, { desc = "Test: ejecutar test" })

vim.keymap.set("n", "<leader>tf", function()
  require("neotest").run.run(vim.fn.expand("%"))
end, { desc = "Test: archivo actual" })

vim.keymap.set("n", "<leader>to", function()
  require("neotest").output.open({ enter = true })
end, { desc = "Test: ver output" })

vim.keymap.set("n", "<leader>ts", function()
  require("neotest").summary.toggle()
end, { desc = "Test: resumen" })


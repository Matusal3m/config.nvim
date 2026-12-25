local map = vim.keymap.set

map("n", "<leader>e", vim.cmd.Ex)

map({ "n", "v" }, "<leader>y", [["+y]])
map("n", "<leader>Y", [[p""+Y]])

map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

map("n", "<leader>[", "<cmd>leftabove vs<CR>")
map("n", "<leader>]", "<cmd>rightbelow vs<CR>")

map('n', '<leader>bo', '<cmd>%bd|e#<CR>')

map('n', '<leader>ds', vim.diagnostic.show)
map('n', '<leader>dh', vim.diagnostic.hide)
map('n', '<leader>dl', function()
    local new_config = not vim.diagnostic.config().virtual_lines
    vim.diagnostic.config({ virtual_lines = new_config, virtual_text = not new_config })
end)

map("n", "gd", vim.lsp.buf.definition, { desc = "Go to Definition" })
map("n", "gi", vim.lsp.buf.implementation, { desc = "Go to Implementation" })
map("n", "gr", vim.lsp.buf.references, { desc = "Find References" })

map("n", "K", vim.lsp.buf.hover, { desc = "Hover Documentation" })

map("n", "<leader>la", vim.lsp.buf.code_action, { desc = "Code Action" })
map("n", "<leader>lr", vim.lsp.buf.rename, { desc = "Rename Symbol" })
map("n", "<leader>lf", function()
    vim.lsp.buf.format()
end, { desc = "Format Document" })

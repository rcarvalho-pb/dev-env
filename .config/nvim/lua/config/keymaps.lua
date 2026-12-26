local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Limpar busca" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Salvar" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Fechar janela" })

map("i", "jj", "<ESC>", { desc = "Exit insert mode" })
map("i", "jk", "<ESC>", { desc = "Exit insert mode" })

map("n", "<C-h>", "<C-w>h", { desc = "Janela à esquerda" })
map("n", "<C-j>", "<C-w>j", { desc = "Janela abaixo" })
map("n", "<C-k>", "<C-w>k", { desc = "Janela acima" })
map("n", "<C-l>", "<C-w>l", { desc = "Janela à direita" })

map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Mover seleção para baixo" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Mover seleção para cima" })

map("n", "<leader>pu", function()
	vim.pack.update()
end, { desc = "Atualizar plugins" })

map("n", "<leader>ya", "<cmd>%yank +<CR>", { desc = "Copiar tudo" })

map("n", "<C-a>", "ggVG", { desc = "Selecione tudo" })

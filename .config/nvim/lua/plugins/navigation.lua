vim.pack.add({
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/folke/flash.nvim",
  "https://github.com/nvim-lua/plenary.nvim", -- exigido pelo harpoon
  { src = "https://github.com/ThePrimeagen/harpoon", version = "harpoon2" },
})

local map = vim.keymap.set

require("oil").setup({
  view_options = { show_hidden = true },
  delete_to_trash = true,
})
map("n", "-", "<cmd>Oil<CR>", { desc = "Abrir pasta" })

local flash = require("flash")
flash.setup()
map({ "n", "x", "o" }, "s", flash.jump, { desc = "Flash" })
map({ "n", "x", "o" }, "S", flash.treesitter, { desc = "Flash treesitter" })

local harpoon = require("harpoon")
harpoon:setup()
map("n", "<leader>a", function() harpoon:list():add() end, { desc = "Harpoon: marcar" })
map("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon: menu" })
for i = 1, 4 do
  map("n", "<leader>" .. i, function() harpoon:list():select(i) end, { desc = "Harpoon: arquivo " .. i })
end

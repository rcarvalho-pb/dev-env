vim.pack.add({
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/tpope/vim-fugitive",
})

require("gitsigns").setup({
  on_attach = function(buf)
    local gs = require("gitsigns")
    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
    end
    map("]c", function() gs.nav_hunk("next") end, "Próxima mudança")
    map("[c", function() gs.nav_hunk("prev") end, "Mudança anterior")
    map("<leader>gp", gs.preview_hunk, "Ver mudança")
    map("<leader>gs", gs.stage_hunk, "Stage da mudança")
    map("<leader>gr", gs.reset_hunk, "Desfazer mudança")
    map("<leader>gb", gs.blame_line, "Blame da linha")
  end,
})

vim.keymap.set("n", "<leader>gg", "<cmd>Git<CR>", { desc = "Status do git" })
require("which-key").add({ { "<leader>g", group = "git" } })

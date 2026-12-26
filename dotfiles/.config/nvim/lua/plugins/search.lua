vim.pack.add({ "https://github.com/nvim-mini/mini.nvim" })

local pick = require("mini.pick")
local extra = require("mini.extra")
pick.setup() -- também assume o vim.ui.select
extra.setup()

-- git só funciona dentro de um repositório; fora dele, usa o modo em Lua
local function in_git(dir)
  return vim.fs.root(dir, ".git") ~= nil
end

local function files(dir)
  dir = dir or vim.fn.getcwd()
  pick.builtin.files(
    { tool = in_git(dir) and "git" or "fallback" },
    { source = { cwd = dir } }
  )
end

local function grep()
  if in_git(vim.fn.getcwd()) then
    pick.builtin.grep_live({ tool = "git" })
  else
    pick.builtin.grep({ tool = "fallback" })
  end
end

local map = vim.keymap.set
map("n", "<leader>ff", function() files() end, { desc = "Arquivos" })
map("n", "<leader>fc", function() files(vim.fn.stdpath("config")) end, { desc = "Config do Neovim" })
map("n", "<leader>fg", grep, { desc = "Texto" })
map("n", "<leader>fb", pick.builtin.buffers, { desc = "Buffers" })
map("n", "<leader>fh", pick.builtin.help, { desc = "Ajuda" })
map("n", "<leader>fr", function() extra.pickers.oldfiles() end, { desc = "Recentes" })
map("n", "<leader>fd", function() extra.pickers.diagnostic() end, { desc = "Diagnósticos" })

require("which-key").add({ { "<leader>f", group = "buscar" } })

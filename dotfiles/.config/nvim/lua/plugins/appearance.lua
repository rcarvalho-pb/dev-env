local icons = true

vim.pack.add({
	"https://github.com/rebelot/kanagawa.nvim",
	"https://github.com/nvim-mini/mini.nvim",
})

require("kanagawa").setup({ theme = "wave" })
vim.cmd.colorscheme("kanagawa")

if icons then
	require("mini.icons").setup()
end
require("mini.statusline").setup({ use_icons = icons })

vim.o.laststatus = 3
vim.o.showmode = false
vim.opt.fillchars:append({ eob = " " })

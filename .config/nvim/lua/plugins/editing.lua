vim.pack.add({ "https://github.com/folke/todo-comments.nvim" })

require("mini.pairs").setup() -- só no modo de inserção
require("todo-comments").setup()

require("mini.ai").setup({
	-- preserva o an/in nativo de seleção
	mappings = { around_next = "", inside_next = "" },
})
require("mini.surround").setup({
	-- prefixo gs para não conflitar com o flash
	mappings = {
		add = "gsa",
		delete = "gsd",
		replace = "gsr",
		find = "gsf",
		find_left = "gsF",
		highlight = "gsh",
	},
})

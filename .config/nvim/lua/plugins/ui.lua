vim.pack.add({ "https://github.com/folke/snacks.nvim" })

local function keys(lhs)
	return function()
		vim.api.nvim_input(lhs)
	end
end

require("snacks").setup({
	input = { enabled = true },
	notifier = { enabled = true },
	indent = { enabled = true },
	dashboard = {
		enabled = true,
		preset = {
			header = "N E O V I M",
			keys = {
				{ key = "f", desc = "Arquivos", action = keys(" ff") },
				{ key = "g", desc = "Buscar texto", action = keys(" fg") },
				{ key = "r", desc = "Recentes", action = keys(" fr") },
				{ key = "c", desc = "Configuração", action = keys(" fc") },
				{ key = "q", desc = "Sair", action = ":qa" },
			},
		},
		-- sem a seção "startup", que depende do lazy.nvim
		sections = {
			{ section = "header" },
			{ section = "keys", gap = 1, padding = 1 },
		},
	},
})

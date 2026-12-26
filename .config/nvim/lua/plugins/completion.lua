vim.pack.add({
	-- fixado na v1: a v2 muda a configuração
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

require("blink.cmp").setup({
	keymap = {
		preset = "default",
		["<CR>"] = { "accept", "fallback" },
		["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "fallback" },
	}, -- <C-y> aceita, <C-n>/<C-p> navegam

	completion = {
		documentation = { auto_show = true, auto_show_delay_ms = 200 },
		menu = {
			draw = {
				columns = {
					{ "label", "label_description", gap = 1 },
					{ "kind" },
					{ "source_name" },
				},
			},
		},
	},

	signature = { enabled = true },

	sources = { default = { "lsp", "path", "snippets", "buffer" } },

	cmdline = {
		completion = { menu = { auto_show = true } },
	},
})

vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/WhoisSethDaniel/mason-tool-installer.nvim",
})

require("config.lsp") -- antes de ativar os servidores

require("mason").setup()
require("mason-tool-installer").setup({
	ensure_installed = {
		"gopls",
		"zls",
		"rust-analyzer",
		"clangd",
		"jdtls",
		"vtsls",
		"lua-language-server",
		"basedpyright",
		"ruff",
		"tree-sitter-cli",
		"stylua",
		"goimports",
		"clang-format",
		"prettier",
		"codelldb",
		"delve",
		"debugpy",
		"js-debug-adapter",
		"java-debug-adapter",
		"java-test",
		"tombi", -- TOML
		"dockerfile-language-server", -- Dockerfile
		"marksman", -- Markdown
		"lemminx", -- XML
		"json-lsp", -- JSON
		"yaml-language-server", -- YAML
	},
})

require("mason-lspconfig").setup({
	automatic_enable = { exclude = { "jdtls" } },
})

require("which-key").add({
	{ "<leader>c", group = "código" },
	{ "<leader>t", group = "alternar" },
})

-- atualiza os parsers quando o plugin for atualizado
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

require("nvim-treesitter").install({
	"go",
	"gomod",
	"gosum",
	"zig",
	"rust",
	"c",
	"cpp",
	"java",
	"javascript",
	"typescript",
	"tsx",
	"lua",
	"python",
	"json",
	"toml",
	"yaml",
	"bash",
	"make",
	"dockerfile",
	"markdown",
	"markdown_inline",
	"xml",
	"ini",
	"editorconfig",
	"properties",
	"ssh_config",
	"git_config",
	"gitignore",
	"gitcommit",
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("config_treesitter", { clear = true }),
	callback = function(args)
		-- só age quando existe parser para o filetype
		if pcall(vim.treesitter.start, args.buf) then
			vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})

vim.filetype.add({
	filename = { [".env"] = "sh" },
	extension = { env = "sh" },
	pattern = { ["%.env%..*"] = "sh" },
})

-- não grava histórico de undo com segredos
vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
	group = vim.api.nvim_create_augroup("config_env", { clear = true }),
	pattern = { ".env", ".env.*", "*.env" },
	callback = function()
		vim.opt_local.undofile = false
	end,
})

local function header_filetype(path, bufnr)
	-- 1. o próprio header usa algo exclusivo de C++?
	if bufnr then
		for _, line in ipairs(vim.api.nvim_buf_get_lines(bufnr, 0, 200, false)) do
			if line:match("^%s*class%s+%w") or line:match("^%s*namespace[%s{]") or line:match("^%s*template%s*<") then
				return "cpp"
			end
		end
	end

	-- 2. o projeto tem arquivos C++?
	local root = vim.fs.root(path, { ".git", "compile_commands.json", "compile_flags.txt" }) or vim.fs.dirname(path)
	local found = vim.fs.find(function(name)
		return name:match("%.cpp$") or name:match("%.cc$") or name:match("%.cxx$")
	end, { path = root, type = "file", limit = 1 })

	return #found > 0 and "cpp" or "c"
end

vim.filetype.add({ extension = { h = header_filetype } })

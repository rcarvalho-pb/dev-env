-- Diagnósticos ---------------------------------------------------------------
vim.diagnostic.config({
	virtual_text = true,
	severity_sort = true,
})

-- Ajustes por servidor -------------------------------------------------------
vim.lsp.config("gopls", {
	filetypes = { "go", "gomod", "gowork" },
	settings = {
		gopls = {
			hints = {
				parameterNames = true,
				assignVariableTypes = true,
				compositeLiteralFields = true,
			},
		},
	},
})

vim.lsp.config("clangd", {
	filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
			hint = { enable = true },
		},
	},
})

local ts_hints = {
	inlayHints = {
		parameterNames = { enabled = "literals" },
		variableTypes = { enabled = true },
		functionLikeReturnTypes = { enabled = true },
	},
}
vim.lsp.config("vtsls", {
	settings = { typescript = ts_hints, javascript = ts_hints },
})

vim.lsp.inlay_hint.enable(true)

-- Atalhos (só existem com LSP ativo) -----------------------------------------
for _, lhs in ipairs({ "grn", "gra", "grr", "gri", "grt", "grx", "gO" }) do
	pcall(vim.keymap.del, "n", lhs)
end
pcall(vim.keymap.del, "x", "gra")

local keys = {
	{ "n", "gd", vim.lsp.buf.definition, "Ir para definição" },
	{ "n", "gD", vim.lsp.buf.declaration, "Ir para declaração" },
	{ "n", "grr", vim.lsp.buf.references, "Referências" },
	{ "n", "gri", vim.lsp.buf.implementation, "Implementações" },
	{ "n", "grt", vim.lsp.buf.type_definition, "Definição do tipo" },
	{ "n", "gO", vim.lsp.buf.document_symbol, "Símbolos do arquivo" },
	{ "n", "<leader>cr", vim.lsp.buf.rename, "Renomear" },
	{ { "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Ações de código" },
	{ "n", "<leader>cd", vim.diagnostic.open_float, "Ver diagnóstico" },
	{
		"n",
		"<leader>th",
		function()
			vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
		end,
		"Inlay hints",
	},
}

local group = vim.api.nvim_create_augroup("config_lsp", { clear = true })

-- pede os inlay hints de novo (contorno: não apareciam ao abrir o arquivo)
local function refresh_hints(client, buf)
	if not vim.api.nvim_buf_is_valid(buf) or client:is_stopped() then
		return
	end
	local method = "workspace/inlayHint/refresh"
	vim.lsp.handlers[method](nil, nil, { client_id = client.id, method = method })
end

vim.api.nvim_create_autocmd("LspAttach", {
	group = group,
	callback = function(args)
		for _, k in ipairs(keys) do
			vim.keymap.set(k[1], k[2], k[3], { buffer = args.buf, desc = k[4] })
		end

		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if not client then
			return
		end

		if client.name == "clangd" then
			vim.keymap.set(
				"n",
				"<leader>ch",
				"<cmd>LspClangdSwitchSourceHeader<CR>",
				{ buffer = args.buf, desc = "Alternar .c e .h" }
			)
		end

		if client:supports_method("textDocument/inlayHint") then
			for _, delay in ipairs({ 1000, 5000 }) do
				vim.defer_fn(function()
					refresh_hints(client, args.buf)
				end, delay)
			end
		end
	end,
})

vim.api.nvim_create_autocmd("LspDetach", {
	group = group,
	callback = function(args)
		for _, client in ipairs(vim.lsp.get_clients({ bufnr = args.buf })) do
			if client.id ~= args.data.client_id then
				return
			end
		end
		for _, k in ipairs(keys) do
			pcall(vim.keymap.del, k[1], k[2], { buffer = args.buf })
		end
		pcall(vim.keymap.del, "n", "<leader>ch", { buffer = args.buf })
	end,
})

-- Progresso ------------------------------------------------------------------
vim.api.nvim_create_autocmd("LspProgress", {
	group = group,
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		local value = ev.data.params.value
		if not client or type(value) ~= "table" then
			return
		end

		local message = value.kind == "end" and "pronto" or value.title or value.message or "carregando"
		vim.notify(message, vim.log.levels.INFO, {
			id = "lsp_" .. client.id,
			title = client.name,
		})
	end,
})

-- Liga e desliga o LSP (global, para conseguir religar) ----------------------
local disabled
vim.keymap.set("n", "<leader>tl", function()
	if disabled then
		vim.lsp.enable(disabled)
		disabled = nil
		return
	end
	local names = vim.tbl_map(function(c)
		return c.name
	end, vim.lsp.get_clients({ bufnr = 0 }))
	if #names > 0 then
		vim.lsp.enable(names, false)
		disabled = names
	end
end, { desc = "LSP" })

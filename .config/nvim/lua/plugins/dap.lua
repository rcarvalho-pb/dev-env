vim.pack.add({
	"https://github.com/mfussenegger/nvim-dap",
	"https://github.com/igorlfs/nvim-dap-view",
})

local dap = require("dap")
local view = require("dap-view")

dap.adapters.codelldb = {
	type = "server",
	port = "${port}",
	executable = { command = "codelldb", args = { "--port", "${port}" } },
}
dap.adapters.delve = {
	type = "server",
	port = "${port}",
	executable = { command = "dlv", args = { "dap", "-l", "127.0.0.1:${port}" } },
}
dap.adapters.python = { type = "executable", command = "debugpy-adapter" }

local native = {
	{
		name = "Executar binário",
		type = "codelldb",
		request = "launch",
		program = function()
			return vim.fn.input("Executável: ", vim.fn.getcwd() .. "/", "file")
		end,
		cwd = "${workspaceFolder}",
	},
}
for _, ft in ipairs({ "c", "cpp", "rust", "zig" }) do
	dap.configurations[ft] = native
end

dap.configurations.go = {
	{ name = "Depurar pacote", type = "delve", request = "launch", program = "${fileDirname}" },
}
dap.configurations.python = {
	{ name = "Depurar arquivo", type = "python", request = "launch", program = "${file}" },
}

local map = vim.keymap.set
map("n", "<leader>db", dap.toggle_breakpoint, { desc = "Breakpoint" })
map("n", "<leader>dc", dap.continue, { desc = "Iniciar ou continuar" })
map("n", "<leader>dn", dap.step_over, { desc = "Próxima linha" })
map("n", "<leader>di", dap.step_into, { desc = "Entrar" })
map("n", "<leader>do", dap.step_out, { desc = "Sair" })
map("n", "<leader>dt", dap.terminate, { desc = "Encerrar" })
map("n", "<leader>dv", view.toggle, { desc = "Painel" })

require("which-key").add({ { "<leader>d", group = "depurar" } })

dap.adapters["pwa-node"] = {
	type = "server",
	host = "127.0.0.1",
	port = "${port}",
	executable = { command = "js-debug-adapter", args = { "${port}", "127.0.0.1" } },
}

local node = {
	{
		name = "Executar arquivo",
		type = "pwa-node",
		request = "launch",
		program = "${file}",
		cwd = "${workspaceFolder}",
		sourceMaps = true,
		skipFiles = { "<node_internals>/**" },
	},
	{
		name = "Anexar a um processo",
		type = "pwa-node",
		request = "attach",
		processId = require("dap.utils").pick_process,
		cwd = "${workspaceFolder}",
		sourceMaps = true,
		skipFiles = { "<node_internals>/**" },
	},
}
dap.configurations.javascript = node
dap.configurations.typescript = node

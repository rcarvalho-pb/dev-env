if vim.fn.executable("jdtls") == 0 then
	vim.notify("jdtls não instalado (:MasonInstall jdtls)", vim.log.levels.WARN)
	return
end

local root = vim.fs.root(0, { "gradlew", "mvnw", "pom.xml", "build.gradle", ".git" }) or vim.fn.getcwd()
local workspace = vim.fn.stdpath("cache") .. "/jdtls/" .. root:gsub("/", "_")
local share = vim.fn.stdpath("data") .. "/mason/share"

local cmd = { "jdtls", "-data", workspace }
local lombok = share .. "/jdtls/lombok.jar"
if vim.uv.fs_stat(lombok) then
	table.insert(cmd, "--jvm-arg=-javaagent:" .. lombok)
end

-- plugins de depuração e testes carregados pelo jdtls
local bundles = vim.fn.glob(share .. "/java-debug-adapter/com.microsoft.java.debug.plugin.jar", true, true)
for _, jar in ipairs(vim.fn.glob(share .. "/java-test/*.jar", true, true)) do
	local name = vim.fs.basename(jar)
	if name ~= "com.microsoft.java.test.runner-jar-with-dependencies.jar" and name ~= "jacocoagent.jar" then
		table.insert(bundles, jar)
	end
end

local jdtls = require("jdtls")
jdtls.start_or_attach({
	cmd = cmd,
	root_dir = root,
	init_options = { bundles = bundles },
	settings = {
		java = { inlayHints = { parameterNames = { enabled = "all" } } },
	},
	on_attach = function()
		jdtls.setup_dap({ hotcodereplace = "auto" })
		require("jdtls.dap").setup_dap_main_class_configs()
	end,
})

local function map(lhs, rhs, desc)
	vim.keymap.set("n", lhs, rhs, { buffer = true, desc = desc })
end
map("<leader>co", jdtls.organize_imports, "Organizar imports")
map("<leader>ct", jdtls.test_nearest_method, "Depurar teste atual")
map("<leader>cT", jdtls.test_class, "Depurar testes da classe")

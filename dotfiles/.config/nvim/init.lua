vim.loader.enable()

-- o leader precisa ser definido antes dos plugins
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.filetypes")
require("plugins")

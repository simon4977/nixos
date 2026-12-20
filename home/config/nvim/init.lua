vim.loader.enable()

_G.Util = require("util")

require("config.options")
require("config.colors")
require("plugins.editor")
require("plugins.treesitter")
require("plugins.coding")
require("plugins.ui")
require("plugins.lsp")
require("config.keymaps")
require("config.autocmds")

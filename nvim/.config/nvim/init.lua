vim.g.mapleader = " " -- before lazy: plugin `keys` capture the leader when they are defined
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")
require("config.lazy")

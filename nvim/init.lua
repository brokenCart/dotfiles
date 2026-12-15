-- Entry point. Neovim runs this file on startup.
-- Leader must be set before plugins load so their keymaps use it.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Set to true after installing a Nerd Font (https://www.nerdfonts.com) to get icons.
vim.g.have_nerd_font = true

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy") -- plugin manager; loads everything in lua/plugins/

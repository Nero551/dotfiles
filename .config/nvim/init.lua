require("config.options")
require("config.keybinds")
require("config.lazy")
vim.env.PATH = vim.env.PATH .. ":" .. vim.fn.expand("~/.local/bin")

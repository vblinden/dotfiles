-- Merino — dark colorscheme matched to Rex's default "Merino Dark" theme.
-- Highlights live in lua/grok/theme.lua.
vim.o.termguicolors = true
vim.g.colors_name = "merino"
vim.o.background = "dark"
require("grok.theme").apply("merino")

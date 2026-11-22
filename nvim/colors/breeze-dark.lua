-- Breeze Dark Color Scheme (Kate KSyntaxHighlighting)
vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "breeze-dark"

require("breeze").load("dark")

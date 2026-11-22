local opt = vim.opt
local g = vim.g

-- Alap dolgok
opt.number = true
opt.relativenumber = false
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true
opt.termguicolors = true
opt.cursorline = true
opt.undofile = true

opt.wrap = true
opt.linebreak = true
opt.showbreak = "↪ "

-- Leader
g.mapleader = " "
g.maplocalleader = " "

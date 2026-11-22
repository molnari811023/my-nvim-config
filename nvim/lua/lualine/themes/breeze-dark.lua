-- Breeze Dark Lualine Theme (Kate KSyntaxHighlighting & KDE 6)
local p = {
  blue       = "#3daee9", -- Breeze Blue
  green      = "#27ae60", -- Kate green
  purple     = "#8e44ad", -- Kate purple
  red        = "#da4453", -- Kate red
  orange     = "#f67400", -- Kate orange
  bg         = "#232629", -- Kate Background
  bg_alt     = "#2A2E32", -- Kate CurrentLine
  panel_bg   = "#31363b",
  fg         = "#cfcfc2",
  fg_bright  = "#fcfcfc",
  fg_muted   = "#7a7c7d",
}

return {
  normal = {
    a = { bg = p.blue, fg = "#232629", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  insert = {
    a = { bg = p.green, fg = "#232629", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  visual = {
    a = { bg = p.purple, fg = "#fcfcfc", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  replace = {
    a = { bg = p.red, fg = "#fcfcfc", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  command = {
    a = { bg = p.orange, fg = "#232629", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  inactive = {
    a = { bg = p.bg_alt, fg = p.fg_muted },
    b = { bg = p.bg_alt, fg = p.fg_muted },
    c = { bg = p.bg, fg = p.fg_muted },
  },
}

-- Breeze Light Lualine Theme (Kate KSyntaxHighlighting & KDE 6)
local p = {
  blue       = "#0057ae", -- Kate blue
  green      = "#006e28", -- Kate green
  purple     = "#644a9b", -- Kate purple
  red        = "#bf0303", -- Kate red
  amber      = "#aa5500", -- Kate amber
  bg         = "#ffffff", -- Kate Background
  bg_alt     = "#eff0f1", -- Breeze Light panel
  fg         = "#1f1c1b",
  fg_bright  = "#000000",
  fg_muted   = "#a0a0a0",
}

return {
  normal = {
    a = { bg = p.blue, fg = "#ffffff", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  insert = {
    a = { bg = p.green, fg = "#ffffff", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  visual = {
    a = { bg = p.purple, fg = "#ffffff", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  replace = {
    a = { bg = p.red, fg = "#ffffff", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  command = {
    a = { bg = p.amber, fg = "#ffffff", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  inactive = {
    a = { bg = p.bg_alt, fg = p.fg_muted },
    b = { bg = p.bg_alt, fg = p.fg_muted },
    c = { bg = p.bg, fg = p.fg_muted },
  },
}

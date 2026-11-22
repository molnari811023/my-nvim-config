-- Yaru-MATE light lualine theme

local p = {
  green      = "#5B7C2F", -- Kontrasztosabb MATE zöld világos háttérhez
  bg         = "#FCFCFC",
  bg_alt     = "#F6F5F4",
  fg         = "#504E55",
  fg_bright  = "#241F31",
  fg_muted   = "#B0AFAC",
  blue       = "#007aa6",
  red        = "#DE374C",
}

return {
  normal = {
    a = { bg = p.green, fg = "#FFFFFF", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  insert = {
    a = { bg = p.green, fg = "#FFFFFF", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  visual = {
    a = { bg = p.green, fg = "#FFFFFF", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  replace = {
    a = { bg = p.red, fg = "#FFFFFF", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  command = {
    a = { bg = p.blue, fg = "#FFFFFF", gui = "bold" },
    b = { bg = p.bg_alt, fg = p.fg_bright },
    c = { bg = p.bg, fg = p.fg },
  },
  inactive = {
    a = { bg = p.bg_alt, fg = p.fg_muted },
    b = { bg = p.bg_alt, fg = p.fg_muted },
    c = { bg = p.bg, fg = p.fg_muted },
  },
}

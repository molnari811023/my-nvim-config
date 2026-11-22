-- Yaru-MATE dark lualine theme
-- Színek összhangban a Yaru-MATE témával (zöld normál/insert/visual, nem narancs)

local p = {
  green      = "#87A556", -- Yaru-MATE signature zöld
  bg         = "#262626", -- libadwaita-dark
  bg_alt     = "#303030", -- libadwaita-dark-alt
  fg         = "#C0BFBC",
  fg_bright  = "#FFFFFF",
  fg_muted   = "#77767B",
  blue       = "#19B6EE",
  red        = "#EA485C",
  yellow     = "#FAA82F",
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

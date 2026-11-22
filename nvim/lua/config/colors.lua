-- ==============================================================================
-- Központi Szín- és Kiemelés- (Highlight) Konfiguráció
-- KDE Kate / KSyntaxHighlighting & Breeze Dark / Light
-- ==============================================================================

local M = {}

-- 1. Központi színpaletta (Kate Breeze Dark)
M.palette = {
  bg              = "#232629", -- Kate háttér
  bg_dark         = "#1b1e20", -- Sötétebb panel háttér
  cursorline_bg   = "#2A2E32", -- Kate aktív sor
  selection_bg    = "#2d5c76", -- Kate kijelölés háttér
  float_bg        = "#2A2E32", -- Lebegő ablakok háttere
  float_border    = "#454a4f", -- Lebegő ablakok kerete
  popup_bg        = "#2A2E32", -- Autocompletion menü háttér
  popup_sel_bg    = "#2d5c76", -- Autocompletion kijelölt elem

  -- Szövegszínek
  fg              = "#cfcfc2", -- Elsődleges szöveg (Kate Normal)
  fg_dim          = "#a5a6a8", -- Másodlagos szöveg
  fg_muted        = "#7a7c7d", -- Halvány / inaktív szöveg (Kate LineNumbers)
  comment         = "#7a7c7d", -- Megjegyzések

  -- Sor- és kurzorszínek
  line_nr         = "#7a7c7d", -- Sorszámok
  line_nr_active  = "#3daee9", -- Aktuális sorszám (Breeze kék)
  cursor          = "#3daee9", -- Kurzor (Breeze kék)

  -- Kate akcentusszínek
  blue            = "#3daee9", -- Breeze Blue
  blue_dark       = "#2980b9", -- Kate DataType kék
  green           = "#27ae60", -- Kate Preprocessor zöld
  yellow          = "#fdbc4b", -- Kate ControlFlow sárga
  orange          = "#f67400", -- Kate DecVal narancs
  red             = "#da4453", -- Kate MarkError piros
  purple          = "#8e44ad", -- Kate Function lila
  teal            = "#27aeae", -- Kate Variable türkiz
}

-- 2. Bufferline plugin színtáblája
local p = M.palette
M.bufferline = {
  background = { fg = p.fg_dim, bg = p.bg },
  fill = { fg = p.fg_muted, bg = p.bg_dark },
  buffer = { fg = p.fg_muted, bg = p.bg },
  buffer_visible = { fg = p.fg_dim, bg = p.cursorline_bg },
  buffer_selected = { fg = "#FFFFFF", bg = p.blue, bold = true },
  separator = { fg = p.bg_dark, bg = p.bg },
  separator_visible = { fg = p.bg_dark, bg = p.cursorline_bg },
  separator_selected = { fg = p.bg_dark, bg = p.blue },
  indicator_selected = { fg = p.blue, bg = p.blue },
  tab = { fg = p.fg_muted, bg = p.bg },
  tab_selected = { fg = "#FFFFFF", bg = p.blue, bold = true },
  pick = { fg = p.red, bg = p.bg },
  pick_selected = { fg = p.red, bg = p.blue },
  modified = { fg = p.yellow, bg = p.bg },
  modified_selected = { fg = p.yellow, bg = p.blue },
  close_button = { fg = p.fg_muted, bg = p.bg },
  close_button_selected = { fg = "#FFFFFF", bg = p.blue },
  diagnostic = { fg = p.fg_muted, bg = p.bg },
  diagnostic_selected = { fg = p.red, bg = p.blue, bold = true },
  hint = { fg = p.fg_muted, bg = p.bg },
  hint_selected = { fg = p.teal, bg = p.blue },
  info = { fg = p.fg_muted, bg = p.bg },
  info_selected = { fg = p.blue, bg = p.blue },
  warning = { fg = p.fg_muted, bg = p.bg },
  warning_selected = { fg = p.yellow, bg = p.blue },
  error = { fg = p.fg_muted, bg = p.bg },
  error_selected = { fg = p.red, bg = p.blue },
  numbers = { fg = p.fg_muted, bg = p.bg },
  numbers_selected = { fg = "#FFFFFF", bg = p.blue },
  duplicate_selected = { fg = p.fg_dim, bg = p.blue, italic = true },
}

function M.setup()
  require("breeze").setup()
end

return M

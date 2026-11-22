-- ==============================================================================
-- Breeze Theme for Neovim (Dark & Light)
-- Hivatalos KDE Kate / KSyntaxHighlighting (Breeze Dark & Breeze Light) paletta
-- KDE Plasma 6 + Wayland + Konsole integrációval
-- ==============================================================================

local M = {}

M.palettes = {
  dark = {
    -- Alap felületi színek (Kate / Breeze Dark)
    bg             = "#232629", -- Kate BackgroundColor
    bg_alt         = "#2A2E32", -- Kate CurrentLine
    bg_darker      = "#1b1e20", -- Sötétebb panel háttér
    panel_bg       = "#31363b", -- Kate IconBorder / Breeze ablak háttér
    fg             = "#cfcfc2", -- Kate Normal text-color
    fg_bright      = "#fcfcfc", -- Breeze kiemelt fehér
    fg_dim         = "#a5a6a8", -- Kate CurrentLineNumber
    fg_muted       = "#7a7c7d", -- Kate Comment / LineNumbers

    -- Sor és kurzor
    cursor         = "#3daee9", -- Breeze Blue kurzor
    cursorline     = "#2A2E32", -- Kate CurrentLine
    line_nr        = "#7a7c7d", -- Kate LineNumbers
    line_nr_active = "#3daee9", -- Breeze kék aktív sorszám

    -- Kijelölés és keresés
    selection_bg   = "#2d5c76", -- Kate TextSelection
    selection_fg   = "#cfcfc2", -- Kate selected-text-color
    search_bg      = "#414857", -- Kate SearchHighlight
    search_fg      = "#fcfcfc",
    cur_search_bg  = "#3daee9", -- Breeze Blue aktív találat
    cur_search_fg  = "#232629",
    match_paren    = "#3daee9", -- Kate BracketMatching kiemelés

    -- Szintaxis (Kate KSyntaxHighlighting Breeze Dark)
    comment        = "#7a7c7d", -- Kate Comment
    doc_comment    = "#a43340", -- Kate Documentation
    string         = "#f44f4f", -- Kate String
    special_char   = "#3daee9", -- Kate SpecialChar / Char
    keyword        = "#cfcfc2", -- Kate Keyword (félkövér)
    control_flow   = "#fdbc4b", -- Kate ControlFlow (félkövér narancssárga)
    func           = "#8e44ad", -- Kate Function (lila)
    type           = "#2980b9", -- Kate DataType (kék)
    variable       = "#27aeae", -- Kate Variable (türkiz)
    constant       = "#27aeae", -- Kate Constant (türkiz, félkövér)
    boolean        = "#27aeae", -- Kate Constant
    number         = "#f67400", -- Kate DecVal / BaseN / Float (narancs)
    preprocessor   = "#27ae60", -- Kate Preprocessor (zöld)
    import         = "#27ae60", -- Kate Import (zöld)
    operator       = "#3f8058", -- Kate Operator (mélyzöld)
    builtin        = "#609ca0", -- Kate BuiltIn (cián)
    heading        = "#8e44ad", -- Kate Function/Heading

    -- Git & Diff
    diff_add       = "#27ae60", -- Kate SavedLines / Preprocessor
    diff_change    = "#f67400", -- Kate ModifiedLines
    diff_delete    = "#da4453", -- Kate MarkError / Warning
    diff_file      = "#2980b9",

    -- Diagnosztika (Kate & Breeze)
    diag_error     = "#da4453", -- Kate MarkError
    diag_warn      = "#f67400", -- Kate MarkWarning
    diag_info      = "#3daee9", -- Breeze Blue
    diag_hint      = "#27aeae", -- Kate Variable türkiz
    diag_ok        = "#27ae60",

    -- Lebegő ablakok és menük
    float_bg       = "#2A2E32",
    float_border   = "#454a4f",
    popup_bg       = "#2A2E32",
    popup_sel_bg   = "#2d5c76",
    popup_sel_fg   = "#fcfcfc",
  },

  light = {
    -- Alap felületi színek (Kate / Breeze Light)
    bg             = "#ffffff", -- Kate BackgroundColor
    bg_alt         = "#f8f7f6", -- Kate CurrentLine
    bg_darker      = "#eff0f1", -- Breeze Light ablak / panel háttér
    panel_bg       = "#f0f0f0", -- Kate IconBorder
    fg             = "#1f1c1b", -- Kate Normal text-color
    fg_bright      = "#000000",
    fg_dim         = "#504e4c",
    fg_muted       = "#a0a0a0", -- Kate LineNumbers

    -- Sor és kurzor
    cursor         = "#0057ae", -- Kate Variable kék kurzor
    cursorline     = "#f8f7f6", -- Kate CurrentLine
    line_nr        = "#a0a0a0", -- Kate LineNumbers
    line_nr_active = "#0057ae", -- Kate kék aktív sorszám

    -- Kijelölés és keresés
    selection_bg   = "#94caef", -- Kate TextSelection
    selection_fg   = "#1f1c1b",
    search_bg      = "#ffff77", -- Kate SearchHighlight
    search_fg      = "#1f1c1b",
    cur_search_bg  = "#3daee9", -- Breeze Blue aktív találat
    cur_search_fg  = "#ffffff",
    match_paren    = "#0057ae",

    -- Szintaxis (Kate KSyntaxHighlighting Breeze Light)
    comment        = "#898887", -- Kate Comment
    doc_comment    = "#607880", -- Kate Documentation
    string         = "#bf0303", -- Kate String (mélyvörös)
    special_char   = "#3daee9", -- Kate SpecialChar
    keyword        = "#1f1c1b", -- Kate Keyword (félkövér)
    control_flow   = "#1f1c1b", -- Kate ControlFlow (félkövér)
    func           = "#644a9b", -- Kate Function (lila)
    type           = "#0057ae", -- Kate DataType (kék)
    variable       = "#0057ae", -- Kate Variable (kék)
    constant       = "#aa5500", -- Kate Constant (borostyán/barna)
    boolean        = "#aa5500",
    number         = "#b08000", -- Kate DecVal / Float (okker)
    preprocessor   = "#006e28", -- Kate Preprocessor (sötétzöld)
    import         = "#ff5500", -- Kate Import (narancs)
    operator       = "#ca60ca", -- Kate Operator (magenta)
    builtin        = "#644a9b",
    heading        = "#644a9b",

    -- Git & Diff
    diff_add       = "#006e28",
    diff_change    = "#b08000",
    diff_delete    = "#bf0303",
    diff_file      = "#0057ae",

    -- Diagnosztika
    diag_error     = "#bf0303",
    diag_warn      = "#b08000",
    diag_info      = "#0057ae",
    diag_hint      = "#006e28",
    diag_ok        = "#2ecc71",

    -- Lebegő ablakok és menük
    float_bg       = "#f8f7f6",
    float_border   = "#d2d2d2",
    popup_bg       = "#f8f7f6",
    popup_sel_bg   = "#94caef",
    popup_sel_fg   = "#1f1c1b",
  },
}

function M.apply_highlights(p)
  local hl = vim.api.nvim_set_hl

  -- --- Alap szerkesztő felület (UI) ---
  hl(0, "Normal",          { fg = p.fg, bg = p.bg })
  hl(0, "NormalNC",        { fg = p.fg_dim, bg = p.bg })
  hl(0, "NormalFloat",     { fg = p.fg, bg = p.float_bg })
  hl(0, "FloatBorder",     { fg = p.float_border, bg = p.float_bg })
  hl(0, "FloatTitle",      { fg = p.cursor, bg = p.float_bg, bold = true })

  hl(0, "Cursor",          { fg = p.bg, bg = p.cursor })
  hl(0, "CursorLine",      { bg = p.cursorline })
  hl(0, "CursorColumn",    { bg = p.cursorline })
  hl(0, "ColorColumn",     { bg = p.cursorline })
  hl(0, "LineNr",          { fg = p.line_nr, bg = p.bg })
  hl(0, "CursorLineNr",    { fg = p.line_nr_active, bg = p.cursorline, bold = true })

  hl(0, "Visual",          { fg = p.selection_fg, bg = p.selection_bg, bold = true })
  hl(0, "VisualNOS",       { fg = p.selection_fg, bg = p.selection_bg, bold = true })

  hl(0, "Search",          { fg = p.search_fg, bg = p.search_bg })
  hl(0, "CurSearch",       { fg = p.cur_search_fg, bg = p.cur_search_bg, bold = true })
  hl(0, "IncSearch",       { fg = p.cur_search_fg, bg = p.cur_search_bg, bold = true })
  hl(0, "MatchParen",      { fg = p.match_paren, bold = true, underline = true })

  hl(0, "Folded",          { fg = p.type, bg = p.cursorline })
  hl(0, "FoldColumn",      { fg = p.line_nr, bg = p.bg })
  hl(0, "SignColumn",      { fg = p.line_nr, bg = p.bg })

  -- Popup / Autocomplete menü
  hl(0, "Pmenu",           { fg = p.fg, bg = p.popup_bg })
  hl(0, "PmenuSel",        { fg = p.popup_sel_fg, bg = p.popup_sel_bg, bold = true })
  hl(0, "PmenuSbar",       { bg = p.cursorline })
  hl(0, "PmenuThumb",      { bg = p.fg_muted })
  hl(0, "PmenuKind",       { fg = p.type, bg = p.popup_bg })
  hl(0, "PmenuKindSel",    { fg = p.popup_sel_fg, bg = p.popup_sel_bg })
  hl(0, "PmenuExtra",      { fg = p.fg_dim, bg = p.popup_bg })
  hl(0, "PmenuExtraSel",   { fg = p.popup_sel_fg, bg = p.popup_sel_bg })

  -- Állapotsor és tabok
  hl(0, "StatusLine",      { fg = p.fg_bright, bg = p.bg_alt })
  hl(0, "StatusLineNC",    { fg = p.fg_muted, bg = p.bg_darker })
  hl(0, "TabLine",         { fg = p.fg_muted, bg = p.bg })
  hl(0, "TabLineFill",     { fg = p.fg_muted, bg = p.bg_darker })
  hl(0, "TabLineSel",      { fg = p.fg_bright, bg = p.cursor, bold = true })
  hl(0, "WinSeparator",    { fg = p.float_border, bg = p.bg })
  hl(0, "VertSplit",       { fg = p.float_border, bg = p.bg })

  -- Karakterek & Üzenetek
  hl(0, "NonText",         { fg = p.fg_muted })
  hl(0, "Whitespace",      { fg = p.fg_muted })
  hl(0, "EndOfBuffer",     { fg = p.bg })
  hl(0, "Directory",       { fg = p.type, bold = true })
  hl(0, "Title",           { fg = p.heading, bold = true })
  hl(0, "ErrorMsg",        { fg = p.diag_error, bold = true })
  hl(0, "WarningMsg",      { fg = p.diag_warn, bold = true })
  hl(0, "ModeMsg",         { fg = p.fg_bright, bold = true })
  hl(0, "MoreMsg",         { fg = p.type, bold = true })
  hl(0, "Question",        { fg = p.preprocessor, bold = true })

  -- --- Hagyományos Szintaxis (Kate alapján) ---
  hl(0, "Comment",         { fg = p.comment, italic = true })
  hl(0, "Constant",        { fg = p.constant, bold = true })
  hl(0, "String",          { fg = p.string })
  hl(0, "Character",       { fg = p.special_char })
  hl(0, "Number",          { fg = p.number })
  hl(0, "Boolean",         { fg = p.boolean, bold = true })
  hl(0, "Float",           { fg = p.number })

  hl(0, "Identifier",      { fg = p.fg })
  hl(0, "Function",        { fg = p.func, bold = true })

  hl(0, "Statement",       { fg = p.keyword, bold = true })
  hl(0, "Conditional",     { fg = p.control_flow, bold = true })
  hl(0, "Repeat",          { fg = p.control_flow, bold = true })
  hl(0, "Label",           { fg = p.control_flow, bold = true })
  hl(0, "Operator",        { fg = p.operator })
  hl(0, "Keyword",         { fg = p.keyword, bold = true })
  hl(0, "Exception",       { fg = p.control_flow, bold = true })

  hl(0, "PreProc",         { fg = p.preprocessor, bold = true })
  hl(0, "Include",         { fg = p.import, bold = true })
  hl(0, "Define",          { fg = p.preprocessor, bold = true })
  hl(0, "Macro",           { fg = p.preprocessor, bold = true })
  hl(0, "PreCondit",       { fg = p.preprocessor, bold = true })

  hl(0, "Type",            { fg = p.type, bold = true })
  hl(0, "StorageClass",    { fg = p.type, bold = true })
  hl(0, "Structure",       { fg = p.type, bold = true })
  hl(0, "Typedef",         { fg = p.type, bold = true })

  hl(0, "Special",         { fg = p.special_char })
  hl(0, "SpecialChar",     { fg = p.special_char })
  hl(0, "Tag",             { fg = p.type })
  hl(0, "Delimiter",       { fg = p.operator })
  hl(0, "SpecialComment",  { fg = p.doc_comment, italic = true })
  hl(0, "Debug",           { fg = p.diag_warn })

  hl(0, "Underlined",      { underline = true })
  hl(0, "Ignore",          { fg = p.fg_muted })
  hl(0, "Error",           { fg = p.diag_error, bold = true, underline = true })
  hl(0, "Todo",            { fg = p.cursor, bold = true })

  -- --- Tree-sitter Kiemelések ---
  hl(0, "@comment",                { link = "Comment" })
  hl(0, "@comment.documentation",  { fg = p.doc_comment, italic = true })
  hl(0, "@string",                 { link = "String" })
  hl(0, "@string.escape",          { link = "SpecialChar" })
  hl(0, "@string.regex",           { fg = p.special_char })
  hl(0, "@character",              { link = "Character" })
  hl(0, "@number",                 { link = "Number" })
  hl(0, "@number.float",           { link = "Float" })
  hl(0, "@boolean",                { link = "Boolean" })

  hl(0, "@function",               { link = "Function" })
  hl(0, "@function.builtin",       { fg = p.builtin, bold = true })
  hl(0, "@function.call",          { fg = p.func })
  hl(0, "@function.method",        { fg = p.func, bold = true })
  hl(0, "@function.method.call",   { fg = p.func })
  hl(0, "@constructor",            { fg = p.type, bold = true })

  hl(0, "@keyword",                { link = "Keyword" })
  hl(0, "@keyword.function",       { fg = p.keyword, bold = true })
  hl(0, "@keyword.return",         { fg = p.control_flow, bold = true })
  hl(0, "@keyword.conditional",    { fg = p.control_flow, bold = true })
  hl(0, "@keyword.repeat",         { fg = p.control_flow, bold = true })
  hl(0, "@keyword.import",         { fg = p.import, bold = true })
  hl(0, "@keyword.storage",        { link = "StorageClass" })

  hl(0, "@type",                   { link = "Type" })
  hl(0, "@type.builtin",           { fg = p.type, bold = true })
  hl(0, "@type.definition",        { link = "Typedef" })

  hl(0, "@constant",               { link = "Constant" })
  hl(0, "@constant.builtin",       { fg = p.constant, bold = true })
  hl(0, "@constant.macro",         { link = "Macro" })

  hl(0, "@variable",               { fg = p.variable })
  hl(0, "@variable.builtin",       { fg = p.builtin })
  hl(0, "@variable.parameter",     { fg = p.fg_bright })
  hl(0, "@variable.member",        { fg = p.variable })
  hl(0, "@property",               { fg = p.fg })

  hl(0, "@operator",               { link = "Operator" })
  hl(0, "@punctuation.delimiter",  { fg = p.operator })
  hl(0, "@punctuation.bracket",    { fg = p.fg })
  hl(0, "@punctuation.special",    { fg = p.special_char })

  hl(0, "@tag",                    { fg = p.type, bold = true })
  hl(0, "@tag.attribute",          { fg = p.func })
  hl(0, "@tag.delimiter",          { fg = p.operator })

  hl(0, "@markup.heading",         { fg = p.heading, bold = true })
  hl(0, "@markup.strong",          { bold = true })
  hl(0, "@markup.italic",          { italic = true })
  hl(0, "@markup.link",            { fg = p.type, underline = true })
  hl(0, "@markup.link.url",        { fg = p.type, italic = true, underline = true })
  hl(0, "@markup.list",            { fg = p.cursor, bold = true })

  -- --- Diagnosztika (LSP) ---
  hl(0, "DiagnosticError",         { fg = p.diag_error })
  hl(0, "DiagnosticWarn",          { fg = p.diag_warn })
  hl(0, "DiagnosticInfo",          { fg = p.diag_info })
  hl(0, "DiagnosticHint",          { fg = p.diag_hint })
  hl(0, "DiagnosticOk",            { fg = p.diag_ok })
  hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = p.diag_error })
  hl(0, "DiagnosticUnderlineWarn",  { undercurl = true, sp = p.diag_warn })
  hl(0, "DiagnosticUnderlineInfo",  { undercurl = true, sp = p.diag_info })
  hl(0, "DiagnosticUnderlineHint",  { undercurl = true, sp = p.diag_hint })

  -- --- Diff & Git ---
  hl(0, "DiffAdd",                 { fg = p.diff_add, bg = p.bg_alt })
  hl(0, "DiffChange",              { fg = p.diff_change, bg = p.bg_alt })
  hl(0, "DiffDelete",              { fg = p.diff_delete, bg = p.bg_alt })
  hl(0, "DiffText",                { fg = p.fg_bright, bg = p.diff_change, bold = true })
  hl(0, "diffAdded",               { fg = p.diff_add })
  hl(0, "diffRemoved",             { fg = p.diff_delete })
  hl(0, "diffChanged",             { fg = p.diff_change })
  hl(0, "diffFile",                { fg = p.diff_file, bold = true })

  -- --- Pluginok (WhichKey, Gitsigns stb.) ---
  hl(0, "WhichKey",                { fg = p.cursor, bold = true })
  hl(0, "WhichKeyGroup",           { fg = p.control_flow })
  hl(0, "WhichKeyDesc",            { fg = p.fg })
  hl(0, "WhichKeySeparator",       { fg = p.line_nr })
  hl(0, "WhichKeyBorder",          { fg = p.float_border, bg = p.float_bg })
  hl(0, "WhichKeyNormal",          { bg = p.float_bg })
  hl(0, "WhichKeyIcon",            { fg = p.cursor })

  hl(0, "GitSignsAdd",             { fg = p.diff_add })
  hl(0, "GitSignsChange",          { fg = p.diff_change })
  hl(0, "GitSignsDelete",          { fg = p.diff_delete })

  -- --- Bufferline fülkezelő ---
  local sel_accent = p.cursor
  hl(0, "BufferLineFill",                { fg = p.fg_muted, bg = p.bg_darker })
  hl(0, "BufferLineBackground",          { fg = p.fg_dim, bg = p.bg })
  hl(0, "BufferLineBufferVisible",       { fg = p.fg_bright, bg = p.cursorline })
  hl(0, "BufferLineBufferSelected",      { fg = "#FFFFFF", bg = sel_accent, bold = true })
  hl(0, "BufferLineSeparator",           { fg = p.bg_darker, bg = p.bg })
  hl(0, "BufferLineSeparatorVisible",    { fg = p.bg_darker, bg = p.cursorline })
  hl(0, "BufferLineSeparatorSelected",   { fg = p.bg_darker, bg = sel_accent })
  hl(0, "BufferLineTab",                 { fg = p.fg_muted, bg = p.bg })
  hl(0, "BufferLineTabSelected",         { fg = "#FFFFFF", bg = sel_accent, bold = true })
  hl(0, "BufferLineModified",            { fg = p.number, bg = p.bg })
  hl(0, "BufferLineModifiedVisible",     { fg = p.number, bg = p.cursorline })
  hl(0, "BufferLineModifiedSelected",    { fg = p.number, bg = sel_accent })
  hl(0, "BufferLineCloseButton",         { fg = p.fg_muted, bg = p.bg })
  hl(0, "BufferLineCloseButtonSelected", { fg = "#FFFFFF", bg = sel_accent })

  -- --- Snacks Dashboard (Breeze Kék & Tiszta betűk) ---
  local is_light = (p.variant == "light")
  local breeze_accent = is_light and "#0057ae" or "#3daee9"
  local menu_fg = is_light and "#1f1c1b" or "#fcfcfc"

  hl(0, "SnacksDashboardHeader",  { fg = breeze_accent, bold = true })
  hl(0, "SnacksDashboardTitle",   { fg = breeze_accent, bold = true })
  hl(0, "SnacksDashboardDesc",    { fg = menu_fg, bold = true })
  hl(0, "SnacksDashboardIcon",    { fg = breeze_accent })
  hl(0, "SnacksDashboardKey",     { fg = breeze_accent, bold = true })
  hl(0, "SnacksDashboardSpecial", { fg = menu_fg })
  hl(0, "SnacksDashboardFile",    { fg = menu_fg })
  hl(0, "SnacksDashboardDir",     { fg = p.fg_muted })
  hl(0, "SnacksDashboardFooter",  { fg = breeze_accent, italic = true })
end

function M.get_system_theme()
  -- KDE Plasma 6 ColorScheme lekérdezése kreadconfig6 segítségével
  local handle = io.popen("kreadconfig6 --file kdeglobals --group General --key ColorScheme 2>/dev/null")
  if handle then
    local res = handle:read("*a")
    handle:close()
    if res and res:lower():find("light") then
      return "light"
    end
  end

  -- Fallback: GNOME/GTK color-scheme
  local g_handle = io.popen("gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null")
  if g_handle then
    local res = g_handle:read("*a")
    g_handle:close()
    if res and res:lower():find("light") then
      return "light"
    end
  end

  return "dark"
end

function M.sync_system(variant)
  local is_light = (variant == "light")
  local plasma_colorscheme = is_light and "BreezeLight" or "BreezeDark"
  local plasma_desktoptheme = is_light and "breeze-light" or "breeze-dark"
  local konsole_scheme = is_light and "BreezeLight" or "BreezeDark"
  local konsole_profile = is_light and "Light" or "Dark"
  local gtk_scheme = is_light and "prefer-light" or "prefer-dark"
  local gtk_theme = is_light and "Breeze" or "Breeze-Dark"
  local p = M.palettes[variant] or M.palettes.dark

  -- 1. Azonnali terminál színátállítás a jelenlegi ablakban
  if vim.v.stderr then
    pcall(vim.api.nvim_chan_send, vim.v.stderr, string.format("\027]11;%s\007\027]10;%s\007\027]12;%s\007", p.bg, p.fg, p.cursor))
    pcall(vim.api.nvim_chan_send, vim.v.stderr, string.format("\033]50;ColorScheme=%s\a", konsole_scheme))
  end

  -- 2. Teljes rendszer és MINDEN megnyitott Konsole ablak/lap (pl. agy / antigravity) frissítése
  local cmd_plasma = string.format([[
    QT_QPA_PLATFORM=offscreen plasma-apply-colorscheme %s >/dev/null 2>&1 || true
    QT_QPA_PLATFORM=offscreen plasma-apply-desktoptheme %s >/dev/null 2>&1 || true
    kwriteconfig6 --file kdeglobals --group General --key ColorScheme %s >/dev/null 2>&1 || true
    gsettings set org.gnome.desktop.interface color-scheme '%s' >/dev/null 2>&1 || true
    gsettings set org.gnome.desktop.interface gtk-theme '%s' >/dev/null 2>&1 || true
    kwriteconfig6 --file konsolerc --group "Desktop Entry" --key "DefaultProfile" "%s.profile" >/dev/null 2>&1 || true
    dbus-send --type=signal /KGlobalSettings org.kde.KGlobalSettings.notifyChange int32:0 int32:0 >/dev/null 2>&1 || true
    qdbus6 org.kde.KWin /KWin org.kde.KWin.reconfigure >/dev/null 2>&1 || true

    if command -v qdbus6 >/dev/null 2>&1; then
      for srv in $(qdbus6 | awk '/org\.kde\.konsole/ {print $1}'); do
        for win in $(qdbus6 "$srv" 2>/dev/null | awk '/^\/Windows\// {print $1}'); do
          qdbus6 "$srv" "$win" org.kde.konsole.Window.setDefaultProfile "%s.profile" >/dev/null 2>&1 || true
        done
        for sess in $(qdbus6 "$srv" 2>/dev/null | awk '/^\/Sessions\// {print $1}'); do
          qdbus6 "$srv" "$sess" org.kde.konsole.Session.setProfile "%s" >/dev/null 2>&1 || true
        done
      done
    fi
  ]], plasma_colorscheme, plasma_desktoptheme, plasma_colorscheme, gtk_scheme, gtk_theme, konsole_profile, konsole_profile, konsole_profile)

  pcall(vim.fn.jobstart, { "bash", "-c", cmd_plasma })
end

function M.load(variant)
  variant = variant or "dark"
  local p = M.palettes[variant]
  if not p then
    variant = "dark"
    p = M.palettes.dark
  end
  p.variant = variant

  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = (variant == "light") and "light" or "dark"
  vim.g.colors_name = "breeze-" .. variant

  M.apply_highlights(p)
  pcall(vim.cmd, "redrawtabline")

  -- Terminál háttér azonnali frissítése OSC szekvenciákkal
  if vim.v.stderr then
    pcall(vim.api.nvim_chan_send, vim.v.stderr, string.format("\027]11;%s\007\027]10;%s\007\027]12;%s\007", p.bg, p.fg, p.cursor))
  end
end

function M.toggle()
  local target = "dark"
  if vim.g.colors_name ~= "breeze-light" and vim.o.background ~= "light" then
    target = "light"
  end

  M.load(target)
  M.sync_system(target)
end

function M.setup()
  local sys = M.get_system_theme()
  M.load(sys)

  vim.api.nvim_create_autocmd("FocusGained", {
    group = vim.api.nvim_create_augroup("BreezeSystemSync", { clear = true }),
    callback = function()
      local cur_sys = M.get_system_theme()
      local cur_nvim = (vim.g.colors_name == "breeze-light" or vim.o.background == "light") and "light" or "dark"
      if cur_sys ~= cur_nvim then
        M.load(cur_sys)
      end
    end,
  })
end

return M

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- clipboard=unnamedplus miatt a y/d/p már a rendszer vágólapjára dolgozik:
-- y = másolás, d = kivágás, p = beillesztés, <leader>w = mentés

-- Ctrl+F = kódblokk ki/becsukása (fold toggle)
map("n", "<C-f>", "za", { noremap = true, silent = true, desc = "Kódblokk ki/becsukása" })

-- K = LSP hover, vagy fold betekintés ha csukott blokkon állsz
map("n", "K", function()
  local winid = require("ufo").peekFoldedLinesUnderCursor()
  if not winid then vim.lsp.buf.hover() end
end, { noremap = true, silent = true, desc = "LSP Hover / Fold betekintés" })

-- Alt+Ctrl+F / <leader>zf = összes blokk nyitása/zárása
local function toggle_all_folds()
  local has_closed_folds = false
  for i = 1, vim.fn.line("$") do
    if vim.fn.foldclosed(i) ~= -1 then
      has_closed_folds = true
      break
    end
  end
  if has_closed_folds then vim.cmd("normal! zR") else vim.cmd("normal! zM") end
end
map("n", "<M-C-f>", toggle_all_folds, { noremap = true, silent = true, desc = "Összes blokk nyitása/zárása" })
map("n", "<leader>zf", toggle_all_folds, { noremap = true, silent = true, desc = "Összes blokk nyitása/zárása" })

-- Ctrl+R Ctrl+X = parancs kimenete a bufferbe (nano-style)
map("n", "<C-r><C-x>", ":r !", opts)

-- Összes kijelölése (Ctrl+A)
map("n", "<C-a>", "ggVG", opts)
map("i", "<C-a>", "<Esc>ggVG", opts)
map("v", "<C-a>", "<Esc>ggVG", opts)

-- Ctrl+D terminál bezárása
map("t", "<C-d>", function() require("snacks").terminal.toggle() end, opts)

-- Puffer / Lap navigáció (Konsole és KDE Plasma kompatibilis)
-- Alt+W = tab bezárása
map("n", "<A-w>", ":tabclose<CR>", opts)
map("i", "<A-w>", "<Esc>:tabclose<CR>", opts)

-- Alt+T = új tab (Ctrl+Shift+T-t a Konsole terminál foglalja)
map("n", "<A-t>", ":tabnew<CR>", opts)
map("i", "<A-t>", "<Esc>:tabnew<CR>", opts)

-- Lap váltás: Ctrl+Alt+Fel / Le
map("n", "<C-A-Up>", ":tabprev<CR>", opts)
map("i", "<C-A-Up>", "<Esc>:tabprev<CR>", opts)
map("n", "<C-A-Down>", ":tabnext<CR>", opts)
map("i", "<C-A-Down>", "<Esc>:tabnext<CR>", opts)

-- Puffer váltás (gyors & megbízható terminálos navigáció)
map("n", "[b", ":bprevious<CR>", { noremap = true, silent = true, desc = "Előző puffer" })
map("n", "]b", ":bnext<CR>", { noremap = true, silent = true, desc = "Következő puffer" })
map("n", "<leader>bd", ":bdelete<CR>", { noremap = true, silent = true, desc = "Puffer bezárása" })

-- Leader+Z = felesleges üres sorok eltávolítása (zap)
map("n", "<leader>z", function()
  local save_cursor = vim.fn.getpos(".")
  vim.cmd([[%s/\n\{3,}/\r\r/e]])
  vim.cmd([[%s/\n\+\%$//e]])
  vim.fn.setpos(".", save_cursor)
end, { noremap = true, silent = true, desc = "󱉟 Üres sorok törlése" })

-- Leader+w = Mentés
map("n", "<leader>w", ":w<CR>", { noremap = true, silent = true, desc = "󰁚 Mentés" })
-- Leader+q = Kilépés
map("n", "<leader>q", ":qa<CR>", { noremap = true, silent = true, desc = "󰐥 Kilépés" })
-- Leader+Q = Kilépés mentés nélkül
map("n", "<leader>Q", ":qa!<CR>", { noremap = true, silent = true, desc = "󰐥 Kilépés mentés nélkül" })

-- Leader+D = Dashboard
map("n", "<leader>d", function() Snacks.dashboard() end, { noremap = true, silent = true, desc = "󰋜 Dashboard" })

-- Leader+U = Undotree
map("n", "<leader>u", ":UndotreeToggle<CR>", { noremap = true, silent = true, desc = "󰆐 Undo fa" })

-- Leader+R = fájl újratöltése (AI külső módosítás után)
map("n", "<leader>r", ":checktime<CR>", { noremap = true, silent = true, desc = "󰑖 Fájl újratöltése" })

-- Snacks Explorer hívás (Ctrl+E)
map("n", "<C-e>", function() require("snacks").explorer() end, opts)

-- F4 terminál indítása minden módban, tiszta hívással
map({ "n", "v", "t" }, "<F4>", function() require("snacks").terminal.toggle() end, opts)
map("i", "<F4>", function()
  vim.cmd("stopinsert")
  require("snacks").terminal.toggle()
end, opts)

-- Plugin keymaps

local function playerctl(args, show_output)
  vim.system(vim.list_extend({ "playerctl" }, args), { text = true }, function(result)
    if result.code ~= 0 then
      vim.schedule(function()
        vim.notify(vim.trim(result.stderr), vim.log.levels.ERROR, { title = "playerctl" })
      end)
    elseif show_output and vim.trim(result.stdout) ~= "" then
      vim.schedule(function()
        vim.notify(vim.trim(result.stdout), vim.log.levels.INFO, { title = "Zene" })
      end)
    end
  end)
end

-- Music
map("n", "<leader>mp", function() playerctl({ "play-pause" }) end, { desc = "Zene lejátszás/szünet" })
map("n", "<leader>mn", function() playerctl({ "next" }) end, { desc = "Következő szám" })
map("n", "<leader>mb", function() playerctl({ "previous" }) end, { desc = "Előző szám" })
map("n", "<leader>ms", function() playerctl({ "shuffle", "Toggle" }) end, { desc = "Shuffle ki/be" })
map("n", "<leader>mc", function()
  playerctl({ "metadata", "--format", "{{artist}} - {{title}}" }, true)
end, { desc = "Aktuális szám" })

-- Debugger (F-billentyűk + Konsole-biztos alternatívák, mert a Konsole az F11-et Fullscreenre foglalja)
map("n", "<F5>", function() require("dap").continue() end, { desc = "Debugger folytatás" })
map("n", "<leader>dc", function() require("dap").continue() end, { desc = "Debugger folytatás" })
map("n", "<F9>", function() require("dap").toggle_breakpoint() end, { desc = "Breakpoint ki/be" })
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Breakpoint ki/be" })
map("n", "<F10>", function() require("dap").step_over() end, { desc = "Debugger átlépés (step over)" })
map("n", "<leader>dO", function() require("dap").step_over() end, { desc = "Debugger átlépés (step over)" })
map("n", "<F11>", function() require("dap").step_into() end, { desc = "Debugger belépés (step into)" })
map("n", "<leader>di", function() require("dap").step_into() end, { desc = "Debugger belépés (step into)" })
map("n", "<F12>", function() require("dap").step_out() end, { desc = "Debugger kilépés (step out)" })
map("n", "<leader>do", function() require("dap").step_out() end, { desc = "Debugger kilépés (step out)" })
map("n", "<leader>bu", function() require("dapui").toggle() end, { desc = "Debugger felület ki/be" })
map("n", "<leader>br", function() require("dap").repl.toggle() end, { desc = "Debugger REPL ki/be" })
map("n", "<leader>bt", function() require("dap").terminate() end, { desc = "Debugger leállítása" })

-- Yank history
map({ "n", "x" }, "y", "<Plug>(YankyYank)", { desc = "Másolás a Yank history-ba" })
map({ "n", "x" }, "p", "<Plug>(YankyPutAfter)", { desc = "Beillesztés másolás után" })
map({ "n", "x" }, "P", "<Plug>(YankyPutBefore)", { desc = "Beillesztés másolás előtt" })
map({ "n", "x" }, "gp", "<Plug>(YankyGPutAfter)", { desc = "Beillesztés kurzor után" })
map({ "n", "x" }, "gP", "<Plug>(YankyGPutBefore)", { desc = "Beillesztés kurzor előtt" })
map("n", "<C-p>", "<Plug>(YankyPreviousEntry)", { desc = "Előző Yank history elem" })
map("n", "<C-n>", "<Plug>(YankyNextEntry)", { desc = "Következő Yank history elem" })
map({ "n", "x" }, "<leader>yy", "<cmd>YankyRingHistory<CR>", { desc = "Yank history" })

-- Lint
map("n", "<leader>ll", function() require("lint").try_lint() end, { desc = "Lint futtatása" })

-- Git
map("n", "]h", function() require("gitsigns").next_hunk() end, { desc = "Következő Git módosítás" })
map("n", "[h", function() require("gitsigns").prev_hunk() end, { desc = "Előző Git módosítás" })
map({ "n", "v" }, "<leader>gs", function() require("gitsigns").stage_hunk() end, { desc = "Git hunk stage" })
map({ "n", "v" }, "<leader>gr", function() require("gitsigns").reset_hunk() end, { desc = "Git hunk visszaállítása" })
map("n", "<leader>gp", function() require("gitsigns").preview_hunk() end, { desc = "Git hunk előnézet" })
map("n", "<leader>gb", function() require("gitsigns").blame_line() end, { desc = "Git sor szerzője" })
map("n", "<leader>gv", "<cmd>DiffviewOpen<CR>", { desc = "Git diff nézet" })
map("n", "<leader>gV", "<cmd>DiffviewClose<CR>", { desc = "Git diff nézet bezárása" })
map("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", { desc = "Git fájl előzmények" })
map("n", "<leader>gH", "<cmd>DiffviewFileHistory<CR>", { desc = "Git projekt előzmények" })

-- Antigravity AI Assistant
map("n", "<leader>ag", "<cmd>Antigravity<CR>", { desc = "󰚩 Antigravity Toggle" })
map("n", "<leader>ai", "<cmd>Antigravity<CR>", { desc = "󰚩 Antigravity Chat" })
map({ "n", "v" }, "<leader>as", function() require("antigravity").ask_selection() end, { desc = "󰚩 Kijelölés küldése Antigravitynek" })
-- Kilépés / bezárás Terminál módból közvetlenül:
map("t", "<Esc><Esc>", "<C-\\><C-n><cmd>Antigravity<CR>", { desc = "󰚩 Antigravity bezárása" })
map("t", "<C-q>", "<C-\\><C-n><cmd>Antigravity<CR>", { desc = "󰚩 Antigravity bezárása" })

map("n", "<leader>n", function() Snacks.notifier.show_history() end, { desc = "󰂚 Értesítés előzmények" })

-- Snacks Toggle
map("n", "<leader>tz", function() Snacks.toggle.zen() end, { desc = " Zen mód" })
map("n", "<leader>tZ", function() Snacks.toggle.zoom() end, { desc = " Nagyítás" })
map("n", "<leader>ti", function() Snacks.toggle.indent() end, { desc = "󱂓 Behúzás" })
map("n", "<leader>tw", function() Snacks.toggle.words() end, { desc = "󰦨 Szókiemelés" })
map("n", "<leader>td", function() Snacks.toggle.diagnostics() end, { desc = "󰒙 Diagnosztika" })
map("n", "<leader>th", function() Snacks.toggle.inlay_hints() end, { desc = "󰌵 Inlay tippek" })
map("n", "<leader>tt", function() Snacks.toggle.treesitter() end, { desc = " Treesitter" })
map("n", "<leader>ts", function() Snacks.toggle.scroll() end, { desc = "󰑤 Animáció" })
map("n", "<leader>tc", function() require("breeze").toggle() end, { desc = "󰔎 Téma váltás (KDE Breeze Dark/Light)" })

-- Trouble (diagnosztika)
map("n", "<leader>xx", ":Trouble diagnostics toggle<CR>", { desc = "󰒙 Diagnosztika" })
map("n", "<leader>xX", ":Trouble diagnostics toggle filter.buf=0<CR>", { desc = "󰊠 Puffer diagnosztika" })

-- Format
map("n", "<leader>f", function() require("conform").format() end, { desc = "󰉿 Kód formázása" })

-- URL megnyitás
map("n", "gx", ":UrlOpen<CR>", { desc = "URL megnyitása" })

-- Színválasztó
map("n", "<leader>C", ":ColorPickOklch<CR>", { desc = "󰏘 OKLCH színválasztó" })
map("n", "<leader>c", ":Shade<CR>", { desc = "󱓻 Színárnyalat" })

-- Aerial (függvényjegyzék)
map("n", "<C-o>", ":AerialToggle<CR>", { desc = "󰉒 Függvényjegyzék" })

-- Egér ki/be kapcsolása
vim.keymap.set("n", "<leader>tm", function()
  if vim.o.mouse == "" then
    vim.o.mouse = "a"
    print("Egér: BE")
  else
    vim.o.mouse = ""
    print("Egér: KI")
  end
end, { desc = "Egér ki/be" })

-- Leader + k = komment ki/be
do
  local api = require("Comment.api")
  map("n", "<leader>k", api.toggle.linewise.current, { desc = "Komment ki/be" })
  map("v", "<leader>k", function()
    local esc = vim.api.nvim_replace_termcodes("<Esc>", true, false, true)
    vim.api.nvim_feedkeys(esc, "nx", false)
    api.toggle.linewise(vim.fn.visualmode())
  end, { desc = "Komment ki/be" })
end

-- Sima sorszámozás ki/be (<leader>tl)
vim.keymap.set("n", "<leader>tl", function()
  if vim.wo.number then
    vim.wo.number = false
    vim.wo.relativenumber = false
    vim.wo.signcolumn = "no"
    print("Sorszámozás: KI")
  else
    vim.wo.number = true
    vim.wo.relativenumber = true
    vim.wo.signcolumn = "yes"
    print("Sorszámozás: BE")
  end
end, { desc = "Sorszámozás ki/be" })

local map = vim.keymap.set
local opts = { noremap = true, silent = true }
local tr = _G.get_tr or require("config.translate").tr

-- clipboard=unnamedplus maps y/d/p directly to the system clipboard.

-- Ctrl+F = toggle code fold
map("n", "<C-f>", "za", { noremap = true, silent = true, desc = tr("Toggle Fold") })

-- K = LSP hover, or peek folded lines under cursor
map("n", "K", function()
  local winid = require("ufo").peekFoldedLinesUnderCursor()
  if not winid then vim.lsp.buf.hover() end
end, { noremap = true, silent = true, desc = tr("LSP Hover / Fold Peek") })

-- Alt+Ctrl+F / <leader>zf = toggle all folds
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
map("n", "<M-C-f>", toggle_all_folds, { noremap = true, silent = true, desc = tr("Toggle All Folds") })
map("n", "<leader>zf", toggle_all_folds, { noremap = true, silent = true, desc = tr("Toggle All Folds") })

-- Ctrl+R Ctrl+X = read command output into buffer (nano-style)
map("n", "<C-r><C-x>", ":r !", opts)

-- Select All (Ctrl+A)
map("n", "<C-a>", "ggVG", opts)
map("i", "<C-a>", "<Esc>ggVG", opts)
map("v", "<C-a>", "<Esc>ggVG", opts)

-- Ctrl+D = toggle terminal
map("t", "<C-d>", function() require("snacks").terminal.toggle() end, opts)

-- Tab navigation (Konsole & KDE Plasma compatible)
map("n", "<A-w>", ":tabclose<CR>", opts)
map("i", "<A-w>", "<Esc>:tabclose<CR>", opts)
map("n", "<A-t>", ":tabnew<CR>", opts)
map("i", "<A-t>", "<Esc>:tabnew<CR>", opts)
map("n", "<C-A-Up>", ":tabprev<CR>", opts)
map("i", "<C-A-Up>", "<Esc>:tabprev<CR>", opts)
map("n", "<C-A-Down>", ":tabnext<CR>", opts)
map("i", "<C-A-Down>", "<Esc>:tabnext<CR>", opts)

-- Buffer navigation
map("n", "[b", ":bprevious<CR>", { noremap = true, silent = true, desc = tr("Previous Buffer") })
map("n", "]b", ":bnext<CR>", { noremap = true, silent = true, desc = tr("Next Buffer") })
map("n", "<leader>bd", ":bdelete<CR>", { noremap = true, silent = true, desc = tr("Close Buffer") })

-- Leader+z = remove excessive empty lines (zap)
map("n", "<leader>z", function()
  local save_cursor = vim.fn.getpos(".")
  vim.cmd([[%s/\n\{3,}/\r\r/e]])
  vim.cmd([[%s/\n\+\%$//e]])
  vim.fn.setpos(".", save_cursor)
end, { noremap = true, silent = true, desc = "󱉟 " .. tr("Remove Empty Lines") })

-- Save / Quit
map("n", "<leader>w", ":w<CR>", { noremap = true, silent = true, desc = "󰁚 " .. tr("Save") })
map("n", "<leader>q", ":qa<CR>", { noremap = true, silent = true, desc = "󰐥 " .. tr("Quit") })
map("n", "<leader>Q", ":qa!<CR>", { noremap = true, silent = true, desc = "󰐥 " .. tr("Quit Without Saving") })

-- Dashboard / Undotree / Reload
map("n", "<leader>d", function() Snacks.dashboard() end, { noremap = true, silent = true, desc = "󰋜 " .. tr("Dashboard") })
map("n", "<leader>u", ":UndotreeToggle<CR>", { noremap = true, silent = true, desc = "󰆐 " .. tr("Undo Tree") })
map("n", "<leader>r", ":checktime<CR>", { noremap = true, silent = true, desc = "󰑖 " .. tr("Reload File") })

-- Snacks Explorer (Ctrl+E)
map("n", "<C-e>", function() require("snacks").explorer() end, opts)

-- F4 terminal toggle
map({ "n", "v", "t" }, "<F4>", function() require("snacks").terminal.toggle() end, opts)
map("i", "<F4>", function()
  vim.cmd("stopinsert")
  require("snacks").terminal.toggle()
end, opts)

-- Music (playerctl)
local function playerctl(args, show_output)
  vim.system(vim.list_extend({ "playerctl" }, args), { text = true }, function(result)
    if result.code ~= 0 then
      vim.schedule(function()
        vim.notify(vim.trim(result.stderr), vim.log.levels.ERROR, { title = "playerctl" })
      end)
    elseif show_output and vim.trim(result.stdout) ~= "" then
      vim.schedule(function()
        vim.notify(vim.trim(result.stdout), vim.log.levels.INFO, { title = tr("Music") })
      end)
    end
  end)
end

map("n", "<leader>mp", function() playerctl({ "play-pause" }) end, { desc = tr("Music Play/Pause") })
map("n", "<leader>mn", function() playerctl({ "next" }) end, { desc = tr("Next Track") })
map("n", "<leader>mb", function() playerctl({ "previous" }) end, { desc = tr("Previous Track") })
map("n", "<leader>ms", function() playerctl({ "shuffle", "Toggle" }) end, { desc = tr("Toggle Shuffle") })
map("n", "<leader>mc", function()
  playerctl({ "metadata", "--format", "{{artist}} - {{title}}" }, true)
end, { desc = tr("Current Track") })

-- Debugger
map("n", "<F5>", function() require("dap").continue() end, { desc = tr("Debugger Continue") })
map("n", "<leader>dc", function() require("dap").continue() end, { desc = tr("Debugger Continue") })
map("n", "<F9>", function() require("dap").toggle_breakpoint() end, { desc = tr("Toggle Breakpoint") })
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = tr("Toggle Breakpoint") })
map("n", "<F10>", function() require("dap").step_over() end, { desc = tr("Debugger Step Over") })
map("n", "<leader>dO", function() require("dap").step_over() end, { desc = tr("Debugger Step Over") })
map("n", "<F11>", function() require("dap").step_into() end, { desc = tr("Debugger Step Into") })
map("n", "<leader>di", function() require("dap").step_into() end, { desc = tr("Debugger Step Into") })
map("n", "<F12>", function() require("dap").step_out() end, { desc = tr("Debugger Step Out") })
map("n", "<leader>do", function() require("dap").step_out() end, { desc = tr("Debugger Step Out") })
map("n", "<leader>bu", function() require("dapui").toggle() end, { desc = tr("Toggle Debugger UI") })
map("n", "<leader>br", function() require("dap").repl.toggle() end, { desc = tr("Toggle Debugger REPL") })
map("n", "<leader>bt", function() require("dap").terminate() end, { desc = tr("Terminate Debugger") })

-- Yank history
map({ "n", "x" }, "y", "<Plug>(YankyYank)", { desc = tr("Yank to History") })
map({ "n", "x" }, "p", "<Plug>(YankyPutAfter)", { desc = tr("Paste After") })
map({ "n", "x" }, "P", "<Plug>(YankyPutBefore)", { desc = tr("Paste Before") })
map({ "n", "x" }, "gp", "<Plug>(YankyGPutAfter)", { desc = tr("GPut After") })
map({ "n", "x" }, "gP", "<Plug>(YankyGPutBefore)", { desc = tr("GPut Before") })
map("n", "<C-p>", "<Plug>(YankyPreviousEntry)", { desc = tr("Previous Yank Entry") })
map("n", "<C-n>", "<Plug>(YankyNextEntry)", { desc = tr("Next Yank Entry") })
map({ "n", "x" }, "<leader>yy", "<cmd>YankyRingHistory<CR>", { desc = tr("Yank History") })

-- Lint
map("n", "<leader>ll", function() require("lint").try_lint() end, { desc = tr("Run Lint") })

-- Git
map("n", "]h", function() require("gitsigns").next_hunk() end, { desc = tr("Next Git Hunk") })
map("n", "[h", function() require("gitsigns").prev_hunk() end, { desc = tr("Previous Git Hunk") })
map({ "n", "v" }, "<leader>gs", function() require("gitsigns").stage_hunk() end, { desc = tr("Stage Git Hunk") })
map({ "n", "v" }, "<leader>gr", function() require("gitsigns").reset_hunk() end, { desc = tr("Reset Git Hunk") })
map("n", "<leader>gp", function() require("gitsigns").preview_hunk() end, { desc = tr("Preview Git Hunk") })
map("n", "<leader>gb", function() require("gitsigns").blame_line() end, { desc = tr("Git Blame Line") })
map("n", "<leader>gv", "<cmd>DiffviewOpen<CR>", { desc = tr("Git Diff View") })
map("n", "<leader>gV", "<cmd>DiffviewClose<CR>", { desc = tr("Close Git Diff View") })
map("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", { desc = tr("Git File History") })
map("n", "<leader>gH", "<cmd>DiffviewFileHistory<CR>", { desc = tr("Git Project History") })

-- Antigravity AI Assistant
map("n", "<leader>ag", "<cmd>Antigravity<CR>", { desc = "󰚩 " .. tr("Antigravity Toggle") })
map("n", "<leader>ai", "<cmd>Antigravity<CR>", { desc = "󰚩 " .. tr("Antigravity Chat") })
map({ "n", "v" }, "<leader>as", function() require("antigravity").ask_selection() end, { desc = "󰚩 " .. tr("Send Selection to Antigravity") })
map("t", "<Esc><Esc>", "<C-\\><C-n><cmd>Antigravity<CR>", { desc = "󰚩 " .. tr("Close Antigravity") })
map("t", "<C-q>", "<C-\\><C-n><cmd>Antigravity<CR>", { desc = "󰚩 " .. tr("Close Antigravity") })

map("n", "<leader>n", function() Snacks.notifier.show_history() end, { desc = "󰂚 " .. tr("Notification History") })

-- Snacks Toggle
map("n", "<leader>tz", function() Snacks.toggle.zen() end, { desc = " " .. tr("Zen Mode") })
map("n", "<leader>tZ", function() Snacks.toggle.zoom() end, { desc = " " .. tr("Zoom") })
map("n", "<leader>ti", function() Snacks.toggle.indent() end, { desc = "󱂓 " .. tr("Indent Guides") })
map("n", "<leader>tw", function() Snacks.toggle.words() end, { desc = "󰦨 " .. tr("Word Highlight") })
map("n", "<leader>td", function() Snacks.toggle.diagnostics() end, { desc = "󰒙 " .. tr("Diagnostics") })
map("n", "<leader>th", function() Snacks.toggle.inlay_hints() end, { desc = "󰌵 " .. tr("Inlay Hints") })
map("n", "<leader>tt", function() Snacks.toggle.treesitter() end, { desc = " " .. tr("Treesitter") })
map("n", "<leader>ts", function() Snacks.toggle.scroll() end, { desc = "󰑤 " .. tr("Smooth Scroll") })
if vim.uv.getuid() ~= 0 then
  map("n", "<leader>tc", function() require("breeze").toggle() end, { desc = "󰔎 " .. tr("Toggle Theme (Breeze Dark/Light)") })
end

-- Trouble (diagnostics)
map("n", "<leader>xx", ":Trouble diagnostics toggle<CR>", { desc = "󰒙 " .. tr("Diagnostics") })
map("n", "<leader>xX", ":Trouble diagnostics toggle filter.buf=0<CR>", { desc = "󰊠 " .. tr("Buffer Diagnostics") })

-- Format
map("n", "<leader>f", function() require("conform").format() end, { desc = "󰉿 " .. tr("Format Code") })

-- Open URL
map("n", "gx", ":UrlOpen<CR>", { desc = tr("Open URL") })

-- Color Picker
map("n", "<leader>C", ":ColorPickOklch<CR>", { desc = "󰏘 " .. tr("OKLCH Color Picker") })
map("n", "<leader>c", ":Shade<CR>", { desc = "󱓻 " .. tr("Color Shade") })

-- Aerial (symbol outline)
map("n", "<C-o>", ":AerialToggle<CR>", { desc = "󰉒 " .. tr("Symbol Outline") })

-- Toggle Mouse
vim.keymap.set("n", "<leader>tm", function()
  if vim.o.mouse == "" then
    vim.o.mouse = "a"
    print(tr("Mouse: ON"))
  else
    vim.o.mouse = ""
    print(tr("Mouse: OFF"))
  end
end, { desc = tr("Toggle Mouse") })

-- Leader + k = toggle comment
do
  local api = require("Comment.api")
  map("n", "<leader>k", api.toggle.linewise.current, { desc = tr("Toggle Comment") })
  map("v", "<leader>k", function()
    local esc = vim.api.nvim_replace_termcodes("<Esc>", true, false, true)
    vim.api.nvim_feedkeys(esc, "nx", false)
    api.toggle.linewise(vim.fn.visualmode())
  end, { desc = tr("Toggle Comment") })
end

-- Toggle Line Numbers (<leader>tl)
vim.keymap.set("n", "<leader>tl", function()
  if vim.wo.number then
    vim.wo.number = false
    vim.wo.relativenumber = false
    vim.wo.signcolumn = "no"
    print(tr("Line Numbers: OFF"))
  else
    vim.wo.number = true
    vim.wo.relativenumber = true
    vim.wo.signcolumn = "yes"
    print(tr("Line Numbers: ON"))
  end
end, { desc = tr("Toggle Line Numbers") })

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  init = function()
    -- fix: scope.nvim triggers BufDelete on tab leave which crashes dashboard
    local orig = vim.api.nvim_del_augroup_by_id
    vim.api.nvim_del_augroup_by_id = function(id)
      pcall(orig, id)
    end
  end,
  config = function(_, opts)
    require("snacks").setup(opts)
    vim.defer_fn(function()
      local sc = require("snacks.statuscolumn")
      local orig = sc.line_signs
      sc.line_signs = function(win, buf, lnum, wanted)
        local signs = orig(win, buf, lnum, wanted)
        for _, s in ipairs(signs) do
          if not s.texthl then
            s.texthl = "Folded"
          end
        end
        return signs
      end
    end, 50)
    vim.ui.select = require("snacks").picker.select
    vim.ui.input = require("snacks").input.input

    -- case-insensitive ABC rendezés a fa-nézetben
    local tree = require("snacks.explorer.tree")
    local Tree = getmetatable(tree).__index
    local orig_walk = Tree.walk
    Tree.walk = function(self, node, fn, opts)
      local abort = fn(node)
      if abort ~= nil then return abort end
      local children = vim.tbl_values(node.children)
      table.sort(children, function(a, b)
        if a.dir ~= b.dir then return a.dir end
        return a.name:lower() < b.name:lower()
      end)
      for c, child in ipairs(children) do
        child.last = c == #children
        abort = false
        if child.dir and (child.open or (opts and opts.all)) then
          abort = Tree.walk(self, child, fn, opts)
        else
          abort = fn(child)
        end
        if abort then return true end
      end
      return false
    end
  end,
  opts = {
    image   = { enabled = false },
    icon    = { enabled = true },
    bigfile = { enabled = true },
    input    = { enabled = true },
    notifier = { enabled = true },
    quickfile = { enabled = true },
    scroll   = { enabled = true },
    statuscolumn = {
      enabled = true,
      folds = {
        open = true,
        git_hl = false,
      },
    },
    words    = { enabled = true },
    zen      = { enabled = true },
    toggle   = { enabled = true },
    picker   = { enabled = true },
    scope    = { enabled = true },
    dashboard = {
      enabled = true,
      preset = {
        keys = {
          { icon = " ", key = "f", desc = (_G.get_tr or require("config.translate").tr)("Find Files"), action = ":lua Snacks.dashboard.pick('files')" },
          { icon = " ", key = "n", desc = (_G.get_tr or require("config.translate").tr)("New File"), action = ":ene | startinsert" },
          { icon = " ", key = "g", desc = (_G.get_tr or require("config.translate").tr)("Live Grep"), action = ":lua Snacks.dashboard.pick('live_grep')" },
          { icon = " ", key = "r", desc = (_G.get_tr or require("config.translate").tr)("Recent Files"), action = ":lua Snacks.dashboard.pick('oldfiles')" },
          { icon = " ", key = "e", desc = (_G.get_tr or require("config.translate").tr)("File Explorer"), action = ":lua Snacks.explorer()" },
          { icon = " ", key = "c", desc = (_G.get_tr or require("config.translate").tr)("Configuration"), action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
          { icon = " ", key = "C", desc = (_G.get_tr or require("config.translate").tr)("Reload Config"), action = ":source $MYVIMRC" },
          { icon = " ", key = "s", desc = (_G.get_tr or require("config.translate").tr)("Restore Session"), section = "session" },
          { icon = "󰒲 ", key = "L", desc = (_G.get_tr or require("config.translate").tr)("Lazy"), action = ":Lazy", enabled = package.loaded.lazy ~= nil },
          { icon = " ", key = "q", desc = (_G.get_tr or require("config.translate").tr)("Quit"), action = ":qa" },
        },
      },
    },
    explorer = {
      enabled = true,
      preview = {
        enabled = true,
      },
    },
    picker = {
      sources = {
        explorer = {
          sort = function(a, b)
            local sa, sb = a.sort or "", b.sort or ""
            if sa:lower() ~= sb:lower() then return sa:lower() < sb:lower() end
            return sa < sb
          end,
          layout = {
            preset = "default",
            preview = true,
          },
          jump = {
            close = true,
          },
        },
      },
    },

    terminal = {
      enabled = true,
      start_insert = true,
      auto_insert = true,
      win = {
        position = "float",
        height = 0.95,
        width = 0.95,
        border = "rounded",
        on_win = function(self)
          vim.schedule(function()
            vim.api.nvim_feedkeys("i", "n", false)
          end)
        end,
        on_close = function()
          vim.schedule(function()
            vim.cmd("startinsert")
          end)
        end,
      },
    },
  },
}

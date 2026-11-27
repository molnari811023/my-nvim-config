return {
  "NakLast/antigravity-cli.nvim",
  cmd = { "Antigravity", "Agy" },
  opts = {
    cmd = vim.fn.executable("agy") == 1 and "agy" or "antigravity-cli",
    width_ratio = 0.8,
    height_ratio = 0.8,
    border = "rounded",
    style = "float",
  },
  config = function(_, opts)
    local ag = require("antigravity")
    ag.setup(opts)

    vim.api.nvim_create_user_command("Agy", function()
      ag.toggle()
    end, { desc = (_G.get_tr or require("config.translate").tr)("Toggle Antigravity AI Assistant (agy)") })

    -- Tényleges kijelölt kód átadása az Antigravity CLI-nek
    ag.ask_selection = function()
      local source_buf = vim.api.nvim_get_current_buf()
      local bufname = vim.api.nvim_buf_get_name(source_buf)
      local identifier = bufname ~= "" and vim.fn.fnamemodify(bufname, ":.") or "unnamed"
      local ft = vim.bo[source_buf].filetype or ""

      local mode = vim.fn.mode()
      local start_line, end_line

      if mode:match("[vV\22]") then
        start_line = vim.fn.line("v")
        end_line = vim.fn.line(".")
        -- Kilépés a visual módból
        vim.cmd("normal! \27")
      else
        start_line = vim.fn.line("'<")
        end_line = vim.fn.line("'>")
        if start_line == 0 or end_line == 0 then
          start_line = vim.fn.line(".")
          end_line = start_line
        end
      end

      if start_line > end_line then
        start_line, end_line = end_line, start_line
      end

      local lines = vim.api.nvim_buf_get_lines(source_buf, start_line - 1, end_line, false)
      local code_text = table.concat(lines, "\n")
      if code_text == "" then
        return
      end

      local header
      if start_line == end_line then
        header = string.format("`%s` (line %d):", identifier, start_line)
      else
        header = string.format("`%s` (lines %d-%d):", identifier, start_line, end_line)
      end

      local text = string.format("%s\n```%s\n%s\n```", header, ft, code_text)

      -- Megkeressük, nyitva van-e már az Antigravity terminál ablak
      local term_win = nil
      local term_buf = nil
      for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        local b = vim.api.nvim_win_get_buf(w)
        local bname = vim.api.nvim_buf_get_name(b)
        if vim.bo[b].buftype == "terminal" and (bname:find("antigravity") or bname:find("agy")) then
          term_win = w
          term_buf = b
          break
        end
      end

      local function send_to_channel(chan)
        if chan and chan ~= 0 then
          vim.api.nvim_chan_send(chan, text)
        end
        vim.cmd("startinsert")
      end

      if term_win and vim.api.nvim_win_is_valid(term_win) then
        -- Már nyitva van az ablak, átváltunk rá és azonnal küldjük
        vim.api.nvim_set_current_win(term_win)
        local chan = vim.bo[term_buf].channel
        send_to_channel(chan)
      else
        -- Nincs nyitva, megnyitjuk a toggle-lel
        ag.toggle()
        local new_buf = vim.api.nvim_get_current_buf()
        local chan = vim.bo[new_buf].channel

        -- Megvárjuk, amíg a CLI betölti a promptot ('>')
        local attempts = 0
        local timer = vim.loop.new_timer()
        timer:start(100, 100, vim.schedule_wrap(function()
          attempts = attempts + 1
          local ready = false
          if vim.api.nvim_buf_is_valid(new_buf) then
            local term_lines = vim.api.nvim_buf_get_lines(new_buf, 0, -1, false)
            for _, l in ipairs(term_lines) do
              if l:find(">") then
                ready = true
                break
              end
            end
          end
          if ready or attempts >= 40 then
            timer:stop()
            timer:close()
            send_to_channel(chan)
          end
        end))
      end
    end
  end,
}

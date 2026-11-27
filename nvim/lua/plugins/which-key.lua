return {
  "folke/which-key.nvim",
  opts = {},
  config = function(_, opts)
    local tr = _G.get_tr or require("config.translate").tr
    local wk = require("which-key")
    wk.setup(opts)
    wk.add({
      { "<leader>a", group = "󰚩 " .. tr("Antigravity") },
      { "<leader>b", group = "󰃤 " .. tr("Debugger") },
      { "<leader>g", group = "󰊢 " .. tr("Git") },
      { "<leader>l", group = "󰁨 " .. tr("Lint") },
      { "<leader>m", group = "󰝚 " .. tr("Music") },
      { "<leader>x", group = "󰒙 " .. tr("Diagnostics") },
      { "<leader>t", group = "󰕍 " .. tr("Toggles") },
      { "<leader>y", group = "󰆏 " .. tr("Yank History") },
    })
  end,
}

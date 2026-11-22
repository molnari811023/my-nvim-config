return {
  "folke/which-key.nvim",
  opts = {},
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)
    wk.add({
      { "<leader>a", group = "󰚩 Antigravity" },
      { "<leader>b", group = "󰃤 Debugger" },
      { "<leader>g", group = "󰊢 Git" },
      { "<leader>l", group = "󰁨 Lint" },
      { "<leader>m", group = "󰝚 Zene" },
      { "<leader>x", group = "󰒙 Diagnosztika" },
      { "<leader>t", group = "󰕍 Kapcsolók" },
      { "<leader>y", group = "󰆏 Yank history" },
    })
  end,
}

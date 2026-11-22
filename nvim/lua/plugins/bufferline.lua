return {
  "akinsho/bufferline.nvim",
  dependencies = "nvim-tree/nvim-web-devicons",
  opts = function()
    return {
      highlights = require("config.colors").bufferline,
    }
  end,
}

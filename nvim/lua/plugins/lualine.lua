return {
  "nvim-lualine/lualine.nvim",
  dependencies = "fneu/breezy",
  opts = {
    options = {
      theme = "auto",
    },
    sections = {
      lualine_z = {
        function()
          return require("battery").get_status_line()
        end,
      },
    },
  },
}

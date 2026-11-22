return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile", "VeryLazy" },
  opts = {
    ensure_installed = "all",
    highlight = { enable = true },
    indent = { enable = true },
  },
  config = function(_, opts)
    require("nvim-treesitter").setup(opts)
    -- health check bugfix: get_install_dir('') trailing slash mismatch
    local config_mod = require("nvim-treesitter.config")
    local orig = config_mod.get_install_dir
    config_mod.get_install_dir = function(dir)
      return vim.fs.normalize(orig(dir))
    end

    -- Automatikus háttérbeli TSInstall all (ha bármelyik parser hiányzik)
    vim.schedule(function()
      pcall(function()
        require("nvim-treesitter.install").install({ "all" }, { summary = true })
      end)
    end)
  end,
}

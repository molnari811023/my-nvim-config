return {
  "nvim-mini/mini.icons",
  version = false,
  lazy = false,
  priority = 1000, -- Ez kényszeríti a Lazy-t, hogy ezzel kezdje a Neovim indítását!
  opts = {},
  init = function()
    package.preload["nvim-web-devicons"] = function()
      require("mini.icons").mock_nvim_web_devicons()
      return package.loaded["nvim-web-devicons"]
    end
  end,
}


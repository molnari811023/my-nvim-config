local function disable_snacks_image_health()
  local ok, img = pcall(require, "snacks.image")
  if ok and img.meta then
    img.meta.health = false
  end
end

-- Ha a snacks.nvim már betöltődött (lazy = false)
disable_snacks_image_health()

-- Ha később töltődik be (lazy = true)
vim.api.nvim_create_autocmd("User", {
  pattern = "LazyLoad",
  callback = function(ev)
    if ev.data == "snacks.nvim" then
      disable_snacks_image_health()
    end
  end,
})

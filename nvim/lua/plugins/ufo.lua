local handler = function(virtText, lnum, endLnum, width, truncate)
  local newVirtText = {}
  local suffix = (" %d "):format(endLnum - lnum)
  local sufWidth = vim.fn.strdisplaywidth(suffix)
  local targetWidth = width - sufWidth
  local curWidth = 0
  for _, chunk in ipairs(virtText) do
    local chunkText = chunk[1]
    local chunkWidth = vim.fn.strdisplaywidth(chunkText)
    if targetWidth > curWidth + chunkWidth then
      table.insert(newVirtText, chunk)
    else
      chunkText = truncate(chunkText, targetWidth - curWidth)
      local hlGroup = chunk[2]
      table.insert(newVirtText, { chunkText, hlGroup })
      chunkWidth = vim.fn.strdisplaywidth(chunkText)
      if curWidth + chunkWidth <= targetWidth then
        table.insert(newVirtText, { " ", hlGroup })
      end
      break
    end
    curWidth = curWidth + chunkWidth
  end
  table.insert(newVirtText, { suffix, "MoreMsg" })
  return newVirtText
end

return {
  "kevinhwang91/nvim-ufo",
  dependencies = "kevinhwang91/promise-async",
  opts = {
    provider_selector = function()
      return { "treesitter", "indent" }
    end,
    fold_virt_text_handler = handler,
    preview = {
      win_config = {
        winhighlight = "Normal:UfoPreview",
        winblend = 0,
      },
    },
  },
  config = function(_, opts)
    require("ufo").setup(opts)
    vim.defer_fn(function()
      vim.wo.foldcolumn = "1"
      vim.cmd("normal! zx")
      vim.cmd("normal! zR")
    end, 50)
  end,
  init = function()
    vim.o.foldcolumn = "1"
    vim.o.foldlevel = 99
    vim.o.foldlevelstart = 99
    vim.o.foldenable = true
    vim.opt.fillchars = {
      foldopen  = "▼",
      foldclose = "▶",
      fold      = " ",
      foldsep   = " ",
      eob       = " ",
    }
  end,
}

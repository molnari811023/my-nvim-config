return {
  "gbprod/yanky.nvim",
  lazy = false,
  opts = {
    ring = {
      history_length = 100,
      storage = "shada",
    },
    preserve_cursor_position = {
      enabled = true,
    },
    system_clipboard = {
      sync_with_ring = true,
    },
  },
}

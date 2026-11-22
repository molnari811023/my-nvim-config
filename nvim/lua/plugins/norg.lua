return {
  "nvim-neorg/tree-sitter-norg",
  build = function()
    local parser_dir = vim.fn.stdpath("data") .. "/site/parser"
    vim.fn.mkdir(parser_dir, "p")
    local src = vim.fn.stdpath("data") .. "/lazy/tree-sitter-norg/src"
    vim.fn.system({
      "gcc", "-shared", "-fPIC",
      "-o", parser_dir .. "/norg.so",
      src .. "/parser.c",
      src .. "/scanner.cc",
      "-I", src,
      "-lstdc++",
    })
  end,
}

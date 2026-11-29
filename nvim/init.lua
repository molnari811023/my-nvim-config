local home = vim.fn.expand("~")
local ruby_bin = vim.fn.glob(home .. "/.local/share/gem/ruby/*/bin")
if ruby_bin ~= "" then
  vim.env.PATH = home .. "/.local/bin:" .. ruby_bin .. ":" .. home .. "/.local/share/perl5/bin:" .. home .. "/.local/share/go/bin:" .. home .. "/.local/share/nvim/mason/bin:" .. vim.env.PATH
else
  vim.env.PATH = home .. "/.local/bin:" .. home .. "/.local/share/gem/ruby/3.3.0/bin:" .. home .. "/.local/share/gem/ruby/3.4.0/bin:" .. home .. "/.local/share/perl5/bin:" .. home .. "/.local/share/go/bin:" .. home .. "/.local/share/nvim/mason/bin:" .. vim.env.PATH
end
vim.env.GOPATH = home .. "/.local/share/go"
vim.env.PERL5LIB = home .. "/.local/share/perl5/lib/perl5"

-- Provider-ek útvonalai
vim.g.node_host_prog = home .. "/.local/bin/neovim-node-host"
local ruby_host = vim.fn.glob(home .. "/.local/share/gem/ruby/*/bin/neovim-ruby-host")
if ruby_host ~= "" then
  vim.g.ruby_host_prog = ruby_host
else
  vim.g.ruby_host_prog = home .. "/.local/share/gem/ruby/3.4.0/bin/neovim-ruby-host"
end
vim.g.perl_host_prog = "/usr/bin/perl"

require("config.translate")
require("config.fix_deprecated")
require("config.lazy")
require("config.fix_snacks_image")
require("config.options")
require("config.keymaps")
require("config.colors").setup()




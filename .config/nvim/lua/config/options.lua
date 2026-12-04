-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Make Mason executables available before lazy-loaded plugins initialize.
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if not vim.env.PATH:find(mason_bin, 1, true) then
  vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
end

vim.opt.list = true
vim.opt.listchars = {
  space = "·", -- Show regular spaces as middle dots
  tab = "» ", -- Show tabs
  trail = "•", -- Show trailing spaces
  nbsp = "␣", -- Show non-breaking spaces
}

-- Force LazyVim to prioritize ruff for formatting and linting
vim.g.lazyvim_python_ruff = "ruff"
-- Use standard pyright (or basedpyright) purely for type-checking syntax maps
vim.g.lazyvim_python_lsp = "pyright"

vim.opt.colorcolumn = "80"

vim.opt.scrolloff = 10
vim.g.lazyvim_prettier_needs_config = true

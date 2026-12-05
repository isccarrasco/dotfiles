-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Make Mason executables available before lazy-loaded plugins initialize.
-- local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
-- if not vim.env.PATH:find(mason_bin, 1, true) then
--   vim.env.PATH = mason_bin .. ":" .. vim.env.PATH
-- end

-- -- Ensure Mason, Homebrew, and NVM binaries are always in Neovim's PATH
-- local extra_paths = {
--   vim.fn.stdpath("data") .. "/mason/bin",
--   "/opt/homebrew/bin",
--   vim.fn.expand("$HOME/.nvm/versions/node/v26.0.0/bin"),
-- }
--
-- for _, p in ipairs(extra_paths) do
--   if vim.fn.isdirectory(p) == 1 and not vim.env.PATH:find(p, 1, true) then
--     vim.env.PATH = p .. ":" .. vim.env.PATH
--   end
-- end

-- 1. Helper to safely prepend existing directories to Neovim's PATH
local function prepend_path(dir)
  if dir and vim.fn.isdirectory(dir) == 1 and not vim.env.PATH:find(dir, 1, true) then
    vim.env.PATH = dir .. ":" .. vim.env.PATH
  end
end

-- 2. Always include Mason executables
prepend_path(vim.fn.stdpath("data") .. "/mason/bin")

-- 3. Dynamically detect Homebrew (works on Apple Silicon /opt/homebrew, Intel /usr/local, and Linuxbrew)
local brew_prefixes = { "/opt/homebrew/bin", "/usr/local/bin", "/home/linuxbrew/.linuxbrew/bin" }
for _, prefix in ipairs(brew_prefixes) do
  prepend_path(prefix)
end

-- 4. Dynamically detect active/default NVM Node version (no hardcoded v26.0.0!)
local nvm_dir = vim.env.NVM_DIR or vim.fn.expand("$HOME/.nvm")
if vim.fn.isdirectory(nvm_dir) == 1 then
  -- Find all installed Node versions and sort descending so the newest version is picked first
  local node_bins = vim.fn.glob(nvm_dir .. "/versions/node/*/bin", false, true)
  table.sort(node_bins, function(a, b)
    return a > b
  end)

  -- Check if NVM has an explicit 'default' alias set (e.g., `nvm alias default 26`)
  local default_alias_file = nvm_dir .. "/alias/default"
  if vim.fn.filereadable(default_alias_file) == 1 then
    local alias_ver = vim.fn.readfile(default_alias_file)[1]
    if alias_ver then
      alias_ver = alias_ver:gsub("^v", ""):gsub("%s+", "")
      local matched = vim.fn.glob(nvm_dir .. "/versions/node/v" .. alias_ver .. "*/bin", false, true)
      if #matched > 0 then
        prepend_path(matched[#matched])
      end
    end
  end

  -- Fallback to the newest installed NVM Node version if no default alias matched
  if #node_bins > 0 then
    prepend_path(node_bins[1])
  end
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

vim.filetype.add({
  extension = {
    mmd = "mermaid",
    mermaid = "mermaid",
  },
})

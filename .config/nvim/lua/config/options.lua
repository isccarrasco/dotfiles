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

-- vim.opt.colorcolumn = "80"
-- vim.opt.showtabline = 2

-- Configure visual fold characters (fillchars)
-- vim.opt.fillchars:append({
--   foldopen = "", -- Downward caret/chevron for open blocks
--   foldclose = "", -- Rightward caret/chevron for closed blocks
--   foldsep = " ", -- Leaves intermediate nesting gutter lines blank
-- })

-- Force the width of the fold indicator column next to the line numbers
-- vim.opt.foldcolumn = "1"
-- vim.opt.foldlevel = 99 -- Prevent blocks from folding on file open
-- vim.opt.foldlevelstart = 99 -- always to start files unfolded
-- vim.opt.foldenable = true -- Keep the code folding framework active

-- vim.g.mapleader = " "
--
-- vim.opt.encoding = "utf-8"
-- vim.opt.fileencoding = "utf-8"
--
-- vim.opt.number = true
-- vim.opt.colorcolumn = "80"
--
-- vim.opt.title = true
-- vim.opt.autoindent = true
-- vim.opt.smartindent = true
-- vim.opt.hlsearch = true
-- vim.opt.backup = false
-- vim.opt.showcmd = true
-- vim.opt.cmdheight = 1
-- vim.opt.laststatus = 3
-- vim.opt.expandtab = true
-- vim.opt.scrolloff = 10
-- vim.opt.shell = "zsh"
-- vim.opt.backupskip = { "/tmp/*", "/private/tmp/*" }
-- vim.opt.inccommand = "split"
-- vim.opt.ignorecase = true -- Case insensitive searching UNLESS /C or capital in search
-- vim.opt.smarttab = true
-- vim.opt.breakindent = true
-- vim.opt.shiftwidth = 2
-- vim.opt.tabstop = 2
-- vim.opt.wrap = false -- No Wrap lines
-- vim.opt.backspace = { "start", "eol", "indent" }
-- vim.opt.path:append({ "**" }) -- Finding files - Search down into subfolders
-- vim.opt.wildignore:append({ "*/node_modules/*" })
-- vim.opt.splitbelow = true -- Put new windows below current
-- vim.opt.splitright = true -- Put new windows right of current
-- vim.opt.splitkeep = "cursor"
-- -- vim.opt.mouse = ""
-- --- vim.opt.mouse = ""
-- vim.opt.showtabline = 1 -- 2 completely overrides dynamic hiding and locks the panels in place
-- -- Undercurl
-- vim.cmd([[let &t_Cs = "\e[4:3m"]])
-- vim.cmd([[let &t_Ce = "\e[4:0m"]])
--
-- -- Add asterisks in block comments
-- vim.opt.formatoptions:append({ "r" })
--
-- vim.cmd([[au BufNewFile,BufRead *.astro setf astro]])
-- vim.cmd([[au BufNewFile,BufRead Podfile setf ruby]])
--
-- -- if vim.fn.has("nvim-0.8") == 1 then
-- --   vim.opt.cmdheight = 0
-- -- end
--
-- -- File types
-- vim.filetype.add({
--   extension = {
--     mdx = "mdx",
--   },
-- })
--
-- vim.g.lazyvim_prettier_needs_config = true
-- vim.g.lazyvim_picker = "telescope"
-- vim.g.lazyvim_cmp = "blink.cmp"
--

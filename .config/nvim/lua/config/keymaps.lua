-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<leader>yp", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  vim.notify("Copied: " .. path)
end, { desc = "Copy absolute file path" })

vim.keymap.set("n", "<leader>yr", function()
  local path = vim.fn.expand("%:.")
  vim.fn.setreg("+", path)
  vim.notify("Copied: " .. path)
end, { desc = "Copy relative file path" })

vim.keymap.set("n", "<leader>yn", function()
  local name = vim.fn.expand("%:t")
  vim.fn.setreg("+", name)
  vim.notify("Copied: " .. name)
end, { desc = "Copy filename" })

vim.keymap.set("n", "<leader>yd", function()
  local directory = vim.fn.expand("%:p:h")
  vim.fn.setreg("+", directory)
  vim.notify("Copied: " .. directory)
end, { desc = "Copy file directory" })

-- Toggle inline virtual text blame for the current line
vim.keymap.set("n", "<leader>gt", "<cmd>Gitsigns toggle_current_line_blame<CR>", { desc = "Toggle Git Blame Inline" })

-- local keymap = vim.keymap
-- local opts = { noremap = true, silent = true }
--
-- --- Increment/decrement
-- keymap.set("n", "+", "<C-a>")
-- keymap.set("n", "-", "<C-x>")
--
-- --- Delete a word backwards
-- -- keymap.set("n", "dw", "vb_d")
-- keymap.set("n", "dw", 'vb"_d')
--
-- --- Select all
-- keymap.set("n", "<C-a>", "gg<S-v>G")
--
-- --- Jumplist
-- keymap.set("n", "<C-m", "<C-i>", opts)
--
-- --- New tab
-- keymap.set("n", "te", ":tabedit")
-- keymap.set("n", "<tab>", ":tabnext<Return>", opts)
-- keymap.set("n", "<s-tab>", ":tabprev<Return>", opts)
--
-- -- Split window
-- keymap.set("n", "ss", ":split<Return>", opts)
-- keymap.set("n", "sv", ":vsplit<Return>", opts)
--
-- -- Move window
-- keymap.set("n", "sh", "<C-w>h")
-- keymap.set("n", "sk", "<C-w>k")
-- keymap.set("n", "sj", "<C-w>j")
-- keymap.set("n", "sl", "<C-w>l")
--
-- -- Resize window
-- keymap.set("n", "<C-w><left>", "<C-w><")
-- keymap.set("n", "<C-w><right>", "<C-w>>")
-- keymap.set("n", "<C-w><up>", "<C-w>+")
-- keymap.set("n", "<C-w><down>", "<C-w>-")
--
-- -- Diagnostics
-- keymap.set("n", "<C-j>", function()
--   vim.diagnostic.jump({ count = 1, float = true })
-- end, opts)
--
-- -- keymap.set("n", "<leader>r", function()
-- --   require("craftzdog.hsl").replaceHexWithHSL()
-- -- end)
-- --
-- -- keymap.set("n", "<leader>i", function()
-- --   require("craftzdog.lsp").toggleInlayHints()
-- -- end)
-- --
-- -- vim.api.nvim_create_user_command("ToggleAutoformat", function()
-- --   require("craftzdog.lsp").toggleAutoformat()
-- -- end, {})
--

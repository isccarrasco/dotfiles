-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- -- 1. Markdown Configurations
-- vim.api.nvim_create_autocmd("FileType", {
--   pattern = { "markdown", "markdown.mdx" },
--   callback = function(args)
--     -- Visually wrap long paragraphs to the window width
--     vim.opt_local.wrap = true
--
--     -- Wrap at word boundaries instead of splitting words
--     vim.opt_local.linebreak = true
--
--     -- Preserve indentation when a visual line wraps
--     vim.opt_local.breakindent = true
--
--     -- vim.opt_local.breakat = " \t;:,."
--     --
--     -- Do not insert physical line breaks automatically
--     vim.opt_local.textwidth = 0
--     -- vim.opt_local.wrapmargin = 0
--
--     -- vim.opt_local.colorcolumn = ""
--     vim.opt_local.showbreak = "↪ "
--     vim.opt_local.formatoptions:remove({ "t", "c", "r", "o" })
--
--     -- Map <leader>uw to quickly toggle table layout wraps manually
--     vim.keymap.set("n", "<leader>uw", "<cmd>setlocal wrap!<CR>", {
--       buffer = args.buf, -- bufnr, -- true,
--       desc = "Toggle Table Wrapping",
--     })
--   end,
-- })

-- 2. Java Configurations (Strict 4-Space Layout)
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "java" },
  callback = function()
    -- 1. Disable autoformatting on save exclusively for this Java file
    vim.b.autoformat = false

    -- 2. Force a 4-space indentation structure for this Java file
    -- vim.opt_local.tabstop = 4 -- Visual tab width
    -- vim.opt_local.shiftwidth = 4 -- Indent size for shifting blocks
    -- vim.opt_local.softtabstop = 4 -- Number of spaces inserted by Tab key
    -- vim.opt_local.expandtab = true -- Convert tabs to actual spaces
  end,
})

-- -- Strip trailing whitespace on Java save, without enabling full autoformat.
-- vim.api.nvim_create_autocmd("BufWritePre", {
--   pattern = "*.java",
--   callback = function()
--     local view = vim.fn.winsaveview()
--     vim.cmd([[keepjumps silent! %s/\s\+$//e]])
--     vim.fn.winrestview(view)
--   end,
-- })
--
-- -- 3. ADDED: DevOps Configurations (YAML / Dockerfiles / Docker Compose)
-- vim.api.nvim_create_autocmd("FileType", {
--   pattern = { "yaml" },
--   callback = function()
--     -- YAML files are incredibly strict: they MUST be 2 spaces, never 4, never tabs!
--     vim.opt_local.tabstop = 2
--     vim.opt_local.shiftwidth = 2
--     vim.opt_local.softtabstop = 2
--     vim.opt_local.expandtab = true
--   end,
-- })

-- 4. Database & Docker Container Configurations (Wrap long statements easily)
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "dockerfile", "sql" },
  callback = function()
    vim.opt_local.wrap = true
  end,
})

-- Disable the concealing in some file formats
-- The default conceallevel is 3 in LazyVim
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "json", "jsonc", "markdown" },
  callback = function()
    vim.wo.spell = false
    vim.opt_local.conceallevel = 0
  end,
})

-- Render standalone .mmd / .mermaid files inline using mmdc + image.nvim
vim.api.nvim_create_autocmd({ "BufWinEnter", "BufWritePost" }, {
  pattern = { "*.mmd", "*.mermaid" },
  callback = function(args)
    local file = vim.api.nvim_buf_get_name(args.buf)
    if file == "" or vim.fn.filereadable(file) == 0 then
      return
    end

    -- Cache rendered PNG in /tmp using a hash of the file path
    local out_png = "/tmp/nvim-mmd-" .. vim.fn.sha256(file):sub(1, 16) .. ".png"

    vim.fn.jobstart({
      "mmdc",
      "-i",
      file,
      "-o",
      out_png,
      "-t",
      "dark",
      "-b",
      "transparent",
      "-s",
      "3",
    }, {
      on_exit = function(_, code)
        if code ~= 0 then
          return
        end
        vim.schedule(function()
          if not vim.api.nvim_buf_is_valid(args.buf) then
            return
          end
          local ok, image_api = pcall(require, "image")
          if not ok then
            return
          end

          local win = vim.fn.bufwinid(args.buf)
          if win == -1 then
            return
          end

          -- Clear previous render for this buffer before drawing the updated one
          image_api.clear(args.buf)

          -- y is 0-indexed in image.nvim, so the last line is (line_count - 1)
          local last_line = math.max(0, vim.api.nvim_buf_line_count(args.buf) - 1)

          local img = image_api.from_file(out_png, {
            buffer = args.buf,
            window = win,
            with_virtual_padding = true,
            y = last_line,
          })
          if img then
            img:render()
          end
        end)
      end,
    })
  end,
})

-- Clear the rendered image when leaving the .mmd buffer
vim.api.nvim_create_autocmd("BufLeave", {
  pattern = { "*.mmd", "*.mermaid" },
  callback = function(args)
    local ok, image_api = pcall(require, "image")
    if ok then
      image_api.clear(args.buf)
    end
  end,
})

return {
  {
    "3rd/image.nvim",
    lazy = false,
    build = false,
    opts = {
      backend = "kitty",
      processor = "magick_cli",

      integrations = {
        -- Keep image links (![](...)) rendering, but only for the image on the
        -- cursor row. Rendering every image in a long markdown file is the
        -- expensive part. "inline" keeps the image in the buffer instead of a popup.
        markdown = {
          enabled = true,
          clear_in_insert_mode = true, -- don't churn images while typing
          download_remote_images = true,
          only_render_image_at_cursor = false, -- true,
          only_render_image_at_cursor_mode = "inline",
          floating_windows = false,
          filetypes = { "markdown", "vimwiki" },
        },
        -- asciidoc = {
        --   enabled = true,
        --   clear_in_insert_mode = true,
        --   download_remote_images = true,
        --   only_render_image_at_cursor = true,
        --   only_render_image_at_cursor_mode = "inline",
        --   floating_windows = false,
        --   filetypes = { "asciidoc", "adoc" },
        -- },
        neorg = { enabled = true, filetypes = { "norg" } },
        -- rst = { enabled = true },
        -- typst = { enabled = true, filetypes = { "typst" } },
        html = { enabled = false },
        css = { enabled = false },
      },
      -- max_width = nil,
      -- max_height = nil,
      -- max_width_window_percentage = nil,

      -- 1. Increase max allowed window size & scale factor so images aren't shrunk down
      max_width_window_percentage = 90,
      max_height_window_percentage = 85, -- Was 50; raising to 85 lets diagrams grow much taller
      scale_factor = 1.5, -- Multiplies rendered image display size in terminal cells

      -- kitty_direct_chunk_size = 4096,
      window_overlap_clear_enabled = false,
      window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "snacks_notif" }, -- , "scrollview", "scrollview_sign" },
      -- editor_only_render_when_focused = false,
      -- tmux_show_only_in_active_window = false,
      hijack_file_patterns = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.avif" },
    },
  },

  {
    "3rd/diagram.nvim",
    ft = { "markdown" },
    dependencies = { "3rd/image.nvim" },
    opts = {
      -- Disable automatic rendering. The defaults were InsertLeave, BufWinEnter
      -- and TextChanged, which spawned mmdc/plantuml/d2 on every text change and
      -- was the main cause of markdown feeling slow. Rendering is now on demand.
      events = {
        render_buffer = { "BufWinEnter", "BufWritePost", "InsertLeave" },
        clear_buffer = { "BufLeave" },
      },
      renderer_options = {
        mermaid = {
          theme = "default",
          background = "transparent",
          -- 2. Double the Mermaid output resolution (was 1 or 2 -> set to 3 or 4)
          scale = 4,
          width = 1600, -- Gives wide flowcharts/sequence diagrams room to expand

          -- width = nil,
          -- height = nil,
          -- cli_args = nil,
        },
        plantuml = {
          charset = "utf-8",
          -- cli_args = nil,
        },
        d2 = {
          theme_id = 200,
          scale = 2,
          -- dark_theme_id = nil,
          -- layout = nil,
          -- sketch = nil,
          -- cli_args = nil,
        },
        -- gnuplot = {
        --   size = nil,
        --   font = nil,
        --   theme = nil,
        --   cli_args = nil,
        -- },
      },
    },
    config = function(_, opts)
      require("diagram").setup(opts)

      -- Re-trigger render 150ms after Markdown loads so Treesitter & window size are ready
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "markdown" },
        callback = function(args)
          vim.defer_fn(function()
            if vim.api.nvim_buf_is_valid(args.buf) and vim.fn.bufwinid(args.buf) ~= -1 then
              require("diagram").render()
            end
          end, 150)
        end,
      })
    end,
    keys = {
      {
        "<leader>md",
        function()
          require("diagram").show_diagram_hover()
        end,
        ft = "markdown",
        desc = "Preview diagram in popup",
      },
      {
        "<leader>mr",
        function()
          require("diagram").render()
        end,
        ft = "markdown",
        desc = "Render / refresh diagrams",
      },
      {
        "<leader>mD",
        function()
          require("diagram").clear()
        end,
        ft = "markdown",
        desc = "Clear rendered diagrams",
      },
      -- {
      --   "<leader>mi",
      --   "<cmd>InlineMarkdown refresh<cr>",
      --   ft = "markdown",
      --   desc = "Refresh inline markdown / mermaid",
      -- },
    },
  },
}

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
          only_render_image_at_cursor = true,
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
      max_height_window_percentage = 50,
      -- scale_factor = 1.0,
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
        render_buffer = { "BufWinEnter", "BufWritePost" },
        clear_buffer = { "BufLeave" },
      },
      renderer_options = {
        mermaid = {
          theme = "default",
          background = "transparent",
          scale = 2,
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
          -- dark_theme_id = nil,
          -- scale = nil,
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

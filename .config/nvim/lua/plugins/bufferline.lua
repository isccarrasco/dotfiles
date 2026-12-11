return {
  {
    "akinsho/bufferline.nvim",
    enabled = true, -- Explicitly re-enables it if Craftzdog's config turned it off
    event = "VeryLazy",
    opts = {
      options = {
        mode = "buffers",
        always_show_bufferline = true, -- Ensures the header panels stay up even with 1 file open
        show_buffer_close_icons = true,

        -- 1. Fancy Tab Shapes: "slant", "padded_slant", "slope", "padded_slope", or "thick"
        separator_style = "thin",

        -- 2. Active Tab Indicator: "underline", "icon", or "none"
        indicator = {
          style = "underline",
        },

        -- 3. Reveal close button when hovering over a tab
        hover = {
          enabled = true,
          delay = 0,
          reveal = {},
          -- reveal = { "close" },
        },

        -- 4. Clean Nerd Font Icons
        buffer_close_icon = "",
        modified_icon = "●",
        close_icon = "",
        left_trunc_marker = "",
        right_trunc_marker = "",

        -- 5. Show tab ordinal numbers (1, 2, 3...) for quick jumping
        numbers = "ordinal",
      },
      highlights = {
        buffer_selected = {
          bold = true,
          italic = true,
        },
      },
    },
  },
}

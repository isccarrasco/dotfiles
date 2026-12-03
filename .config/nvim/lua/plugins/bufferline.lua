return {
  {
    "akinsho/bufferline.nvim",
    enabled = true, -- Explicitly re-enables it if Craftzdog's config turned it off
    event = "VeryLazy",
    opts = {
      options = {
        always_show_bufferline = false, -- Ensures the header panels stay up even with 1 file open
        mode = "buffers",
      },
    },
  },
}

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          files = {
            hidden = true,
            ignored = true,
            exclude = {
              "node_modules",
              "target",
              ".git",
              ".venv",
            },
          },
          explorer = {
            auto_close = true,
            follow_file = true,
            hidden = true,
            ignored = true,
            exclude = {
              "node_modules",
            },
            layout = {
              -- preset = "vertical",
              preset = "default",
              preview = false,
              layout = {
                width = 0.55,
                height = 0.8,
                min_width = 60,
              },
            },
            jump = {
              close = true,
            },
          },
        },
      },
    },
  },
}

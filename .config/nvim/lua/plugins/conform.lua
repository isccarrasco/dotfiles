return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      java = { "google-java-format" },
      -- Stop Prettier from padding/bloating Markdown tables on save
      markdown = {},
      ["markdown.mdx"] = {},
    },
  },
  keys = {
    {
      "<leader>cG",
      function()
        local hunks = require("gitsigns").get_hunks()
        if not hunks then
          return
        end
        local format = require("conform").format
        for i = #hunks, 1, -1 do
          local hunk = hunks[i]
          if hunk ~= nil and hunk.type ~= "delete" then
            local start = hunk.added.start
            local last = start + hunk.added.count
            format({
              async = true,
              lsp_fallback = true,
              range = {
                start = { start, 0 },
                ["end"] = { last, 0 },
              },
            })
          end
        end
      end,
      desc = "Format Git Modified Hunks",
    },
  },
}

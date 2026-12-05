return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      -- Ensure the default array exists before extending it
      if type(opts.ensure_installed) ~= "table" then
        opts.ensure_installed = {}
      end

      -- Safely append your custom languages to the existing list
      vim.list_extend(opts.ensure_installed, {
        "groovy",
        "go",
        "css",
        "scss",
        "xml",
        "fish",
        "graphql",
        "svelte",
        "mermaid", -- Mermaid.js Diagrams
        "cypher",
      })

      -- Return the updated opts table
      return opts
    end,

    init = function()
      vim.filetype.add({
        extension = {
          cypher = "cypher", -- Maps .cypher files to the cypher filetype
          cql = "cypher", -- Maps .cql files to the cypher filetype
          mmd = "mermaid",
          mermaid = "mermaid",
        },
      })
    end,
  },
}

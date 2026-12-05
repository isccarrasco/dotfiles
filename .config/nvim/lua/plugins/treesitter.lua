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
        "bash",
        "gitignore",
        "http",
        "cpp",
        "cmake",
        "python",
        "java",
        "groovy",
        "go",
        "php",
        "javascript",
        "typescript",
        "lua",
        "html",
        "css",
        "scss",
        "json",
        "xml",
        "markdown",
        "markdown_inline",
        "astro",
        "fish",
        "graphql",
        "svelte",
        "mermaid", -- Mermaid.js Diagrams

        "query",
        "regex",
        "tsx",
        "vim",
        "yaml",
      })

      -- Return the updated opts table
      return opts
    end,

    init = function()
      vim.filetype.add({
        extension = {
          mdx = "mdx",
          cypher = "cypher", -- Maps .cypher files to the cypher filetype
          cql = "cypher", -- Maps .cql files to the cypher filetype
        },
      })
      -- Bind the mdx filetype to the markdown parser
      vim.treesitter.language.register("markdown", "mdx")
    end,
  },
}

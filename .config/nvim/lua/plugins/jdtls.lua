return {
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      -- JDT LS does not accept compiler rules as settings.java.compiler.*.
      -- They must come from a .prefs file referenced by java.settings.url.
      opts.settings = vim.tbl_deep_extend("force", opts.settings or {}, {
        java = {
          settings = {
            url = vim.fn.stdpath("config") .. "/java-settings.prefs",
          },
          completion = {
            importOrder = { "java", "javax", "jakarta", "org", "com" },
          },
        },
      })

      -- Neotest owns <leader>tt / <leader>tr in Java buffers. LazyVim's java
      -- extra otherwise registers buffer-local jdtls DAP test keymaps that
      -- shadow the global Neotest ones. This also skips the java-test DAP bundle.
      opts.test = false

      return opts
    end,
  },
}

return {
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      -- JDT LS does not accept compiler rules as settings.java.compiler.*.
      -- They must come from a .prefs file referenced by java.settings.url.
      -- 1. JDT LS compiler rules from .prefs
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

      -- 2. Attach Spring Boot JDTLS extension JARs (if spring-boot.nvim is installed)
      local ok, spring_boot = pcall(require, "spring_boot")
      if ok then
        opts.init_options = opts.init_options or {}
        opts.init_options.bundles = opts.init_options.bundles or {}
        vim.list_extend(opts.init_options.bundles, spring_boot.java_extensions())
      end

      -- Neotest owns <leader>tt / <leader>tr in Java buffers. LazyVim's java
      -- extra otherwise registers buffer-local jdtls DAP test keymaps that
      -- shadow the global Neotest ones. This also skips the java-test DAP bundle.
      -- 3. Keep opts.test = false so Neotest owns <leader>tt / <leader>tr
      opts.test = false

      return opts
    end,
  },
}

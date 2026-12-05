return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}

      vim.list_extend(opts.ensure_installed, {
        "stylua",
        "shellcheck",
        "shfmt",
        -- "flake8",

        "luacheck",
        "rust-analyzer",
        "selene",
        "uv",
        "jdtls",
        "java-debug-adapter",
        "java-test",
        "vscode-spring-boot-tools", -- Provides the engine behind `sts6` properties autocomplete
        -- "lombok-language-server", -- Installs a standalone lombok jar we can extract
        "sonarlint-language-server",
        "cmake-language-server",
        "docker-compose-linter",
        "docker-language-server",
        "dockerfmt",
        "dotenv-linter",
        "markdownlint-cli2",
        "markdown-toc",
      })
      return opts
    end,

    -- config = function(_, opts)
    --   -- Ensure Mason can find system tools such as tar when Neovim
    --   -- is launched from a GUI rather than a shell.
    --   if vim.fn.has("mac") == 1 then
    --     vim.env.PATH = "/usr/bin:/bin:" .. vim.env.PATH
    --   end
    --
    --   require("mason").setup(opts)
    --
    --   local registry = require("mason-registry")
    --
    --   local jdtls_version = "1.56.0"
    --
    --   registry.refresh(function()
    --     local package = registry.get_package("jdtls")
    --     local installed_version = package:is_installed() and package:get_installed_version()
    --
    --     if installed_version ~= jdtls_version then
    --       package:install({ version = jdtls_version, force = true }, function(success, result)
    --         if success then
    --           vim.notify("Installed JDTLS " .. jdtls_version)
    --         else
    --           vim.notify("JDTLS install failed: " .. tostring(result), vim.log.levels.ERROR)
    --         end
    --       end)
    --     end
    --   end)
    -- end,
  },
}

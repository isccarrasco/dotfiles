return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}

      vim.list_extend(opts.ensure_installed, {
        -- Java / SonarQube
        "google-java-format",
        "sonarlint-language-server",
        "vscode-spring-boot-tools",

        -- Shell, Docker & Env linters/formatters
        "shellcheck",
        "dockerfmt",
        "dotenv-linter",

        -- Lua linter
        "selene",
      })
      return opts
    end,
  },
}

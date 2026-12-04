return {

  -- Add the java test adapter
  {
    "rcasia/neotest-java",
    ft = "java",
    dependencies = {
      "mfussenegger/nvim-jdtls",
      "mfussenegger/nvim-dap", -- for debugging (optional)
      "rcarriga/nvim-dap-ui", -- recommended
      "theHamsta/nvim-dap-virtual-text", -- recommended
    },
  },

  {
    "nvim-neotest/neotest",
    dependencies = {
      "marilari88/neotest-vitest",
      "nvim-neotest/neotest-jest",
      "rcasia/neotest-java", -- Ensure the java adapter is ready when neotest launches
    },
    opts = {
      adapters = {
        ["neotest-java"] = {},
        ["neotest-python"] = {
          runner = "pytest",
          args = { "--no-header", "--no-summary", "-q" },
          python = function(root)
            -- 1. Check for a local .venv created by `uv`
            local venv = vim.fs.find(".venv", {
              path = root,
              upward = true,
              type = "directory",
            })[1]

            if venv then
              return vim.fs.joinpath(venv, "bin", "python")
            end

            -- 2. Check if a virtual environment is already active in your shell
            if vim.env.VIRTUAL_ENV then
              return vim.fs.joinpath(vim.env.VIRTUAL_ENV, "bin", "python")
            end

            return vim.fn.exepath("python3")
          end,
        },
        ["neotest-vitest"] = {
          filter_dir = function(name)
            return name ~= "node_modules"
          end,
        },
        ["neotest-jest"] = {
          jestCommand = "pnpm exec jest",
          cwd = function(path)
            return vim.fs.root(path, "package.json")
          end,
        },
      },
    },
  },
}

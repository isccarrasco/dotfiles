return {
  {
    "Bekaboo/dropbar.nvim",
    event = "LazyFile",
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options.section_separators = { left = "", right = "" }
      opts.options.component_separators = { left = "", right = "" }

      -- Cache runtime versions per working directory so statusline never lags
      local cache = {}

      local function get_python_venv()
        if vim.env.VIRTUAL_ENV then
          return vim.fn.fnamemodify(vim.env.VIRTUAL_ENV, ":t")
        end
        local root = vim.fn.getcwd()
        if cache[root .. "_py"] ~= nil then
          return cache[root .. "_py"]
        end
        local venv = vim.fs.find(".venv", { path = root, upward = true, type = "directory" })[1]
        local result = venv and ".venv" or ""
        cache[root .. "_py"] = result
        return result
      end

      local function get_java_version()
        if cache.java_ver ~= nil then
          return cache.java_ver
        end

        local ver = ""
        if vim.env.JAVA_HOME and vim.env.JAVA_JOME ~= "" then
          local real_home = vim.fn.resolve(vim.env.JAVA_HOME)
          ver = vim.fn.fnamemodify(real_home, ":t")
        else
          local java_bin = vim.fn.resolve(vim.fn.exepath("java"))
          ver = java_bin:match("/candidates/java/([^/]+)/bin/java") or ""
          return cache.java_ver
        end

        ver = ver:gsub("[%c%%]", "")

        cache.java_ver = ver
        return cache.java_ver
      end

      local function get_node_version()
        if cache.node_ver then
          return cache.node_ver
        end
        local node_path = vim.fn.exepath("node")
        cache.node_ver = node_path:match("/(v[%d%.]+)/bin/node") or ""
        return cache.node_ver
      end

      -- 1. Python uv/.venv badge (only in Python files)
      table.insert(opts.sections.lualine_x, 1, {
        function()
          local venv = get_python_venv()
          return venv ~= "" and (" " .. venv) or ""
        end,
        cond = function()
          return vim.bo.filetype == "python"
        end,
        color = { fg = "#a6e3a1", gui = "bold" }, -- Catppuccin Green
      })

      -- 2. Java SDKMAN badge (only in Java / Maven / Gradle files)
      table.insert(opts.sections.lualine_x, 1, {
        function()
          local ver = get_java_version()
          return ver ~= "" and (" " .. ver) or ""
        end,
        cond = function()
          local ft = vim.bo.filetype
          local name = vim.fn.expand("%:t")
          return ft == "java" or ft == "groovy" or name == "pom.xml"
        end,
        color = { fg = "#fab387", gui = "bold" }, -- Catppuccin Peach
      })

      -- 3. Node version badge (only in JS/TS/Web files)
      table.insert(opts.sections.lualine_x, 1, {
        function()
          local ver = get_node_version()
          return ver ~= "" and (" " .. ver) or ""
        end,
        cond = function()
          local web_fts =
            { javascript = true, typescript = true, typescriptreact = true, javascriptreact = true, astro = true }
          return web_fts[vim.bo.filetype] == true
        end,
        color = { fg = "#94e2d5", gui = "bold" }, -- Catppuccin Teal
      })

      -- 4. Active LSP servers + Conform formatters
      table.insert(opts.sections.lualine_x, 1, {
        function()
          local names = {}
          for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
            table.insert(names, client.name)
          end
          local ok, conform = pcall(require, "conform")
          if ok then
            for _, fmt in ipairs(conform.list_formatters_for_buffer(0)) do
              table.insert(names, fmt)
            end
          end
          if #names == 0 then
            return ""
          end
          return "  " .. table.concat(names, ", ")
        end,
        color = { fg = "#89b4fa", gui = "bold" }, -- Catppuccin Blue
      })

      -- 5. Active DAP Debugging session badge
      table.insert(opts.sections.lualine_c, {
        function()
          return " " .. require("dap").status()
        end,
        cond = function()
          return package.loaded["dap"] and require("dap").status() ~= ""
        end,
        color = { fg = "#f38ba8", gui = "bold" }, -- Catppuccin Red
      })
    end,
  },
  {
    "b0o/incline.nvim",
    event = "BufReadPre",
    opts = {
      window = { margin = { vertical = 0, horizontal = 1 } },
      hide = { cursorline = true },
    },
  },
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = "LazyFile",
  },
}

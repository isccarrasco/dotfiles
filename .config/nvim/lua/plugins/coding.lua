return {
  {
    "nvim-mini/mini.bracketed",
    event = "VeryLazy", -- Loads faster in the background
    opts = {
      file = { suffix = "" }, -- Disabled
      window = { suffix = "" }, -- Disabled
      quickfix = { suffix = "" }, -- Disabled
      yank = { suffix = "" }, -- Disabled
      treesitter = { suffix = "n" }, -- Maps to [n / ]n
    },
  },
  {
    "rachartier/tiny-code-action.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim" },
    },
    event = "LspAttach",
    opts = {
      -- 1. Switch the rendering engine to Delta
      -- backend = "vim",
      backend = "delta",
    },
  },
  {
    "saghen/blink.cmp",
    opts = {
      -- 1. IDE Keymaps: Use Tab/Enter to accept, arrows or Ctrl+n/p to navigate
      keymap = {
        preset = "enter",
        ["<Tab>"] = { "select_next", "fallback" },
        ["<S-Tab>"] = { "select_prev", "fallback" },
        -- ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" }, -- IntelliJ manual trigger
        ["<C-Space>"] = false,
        ["<C-j>"] = { "show", "show_documentation", "hide_documentation" },
      },

      completion = {
        -- 2. Visuals: Show documentation windows side-by-side like IntelliJ
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,
          window = { border = "rounded" },
        },

        -- 3. Menu Settings: Add sleek borders to the autocomplete popup list
        menu = {
          -- Automatically show the completion menu as you type
          auto_show = true,
          border = "rounded",
          draw = {
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "kind" },
              { "source_name" },
            },
          },
        },

        -- 4. Behavior: Automatically preselect the first method/function match
        list = {
          selection = {
            -- Automatically preselect the first item in the list (JetBrains style)
            -- preselect = false, -- Set to true if you want Enter to accept the 1st item without pressing Tab,
            preselect = true,
            -- Set to true if you want typing to automatically insert the selection
            auto_insert = false,
          },
        },

        -- Show inline ghost text previews
        ghost_text = { enabled = true },
      },

      -- 5. Signature Help: Show active parameter types as you type inside methods
      signature = {
        enabled = true,
        trigger = {
          enabled = true,
          show_on_keyword = false,
          show_on_trigger_character = true,
          show_on_insert = false, -- true,
          show_on_insert_on_trigger_character = true,
        },
        window = { border = "rounded" },
      },
    },
  },
  {
    "andythigpen/nvim-coverage",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "Coverage", "CoverageToggle", "CoverageLoad", "CoverageSummary" },
    keys = {
      { "<leader>tc", "<cmd>CoverageToggle<cr>", desc = "Toggle Test Coverage" },
      { "<leader>tC", "<cmd>CoverageSummary<cr>", desc = "Test Coverage Summary" },
    },
    opts = {
      commands = true, -- Adds global commands like :Coverage
      highlights = {
        -- Customize colors to match your theme
        covered = { fg = "#B5CEA8" }, -- Green for tested code
        uncovered = { fg = "#F44747" }, -- Red for code missing tests
      },
      signs = {
        -- Visual indicators on the left sign-column
        covered = { text = "▎" },
        uncovered = { text = "▎" },
      },
    },
  },

  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    keys = {
      { "<leader>re", ":Refactor extract ", mode = "x", desc = "Extract Function" },
      { "<leader>rv", ":Refactor extract_var ", mode = "x", desc = "Extract Variable" },
      { "<leader>ri", ":Refactor inline_var", mode = { "n", "x" }, desc = "Inline Variable" },
    },
    opts = {},
  },

  {
    "folke/noice.nvim",
    opts = {
      presets = {
        lsp_doc_border = true,
      },
      views = {
        hover = {
          size = {
            max_width = 80,
            max_height = 20,
          },
        },
      },
    },
  },

  {
    "JavaHello/spring-boot.nvim",
    ft = { "java", "yaml", "jproperties" },
    dependencies = {
      "mfussenegger/nvim-jdtls",
    },
    opts = {
      -- Only start Spring Boot LS when the project actually has a Spring Boot dependency
      project_filter = function(root_dir)
        return require("spring_boot.util").has_spring_boot_dependency(root_dir)
      end,
    },
  },
}

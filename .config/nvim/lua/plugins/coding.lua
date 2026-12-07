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
      -- It seamlessly works with LazyVim's default pickers:
      { "nvim-lua/plenary.nvim" },
      -- { "nvim-telescope/telescope.nvim" },
      -- { "ibhagwan/fzf-lua" }, -- Uncomment if you use the fzf extra
    },
    event = "LspAttach",
    opts = {
      -- You can use "vim" (builtin diff), or "delta" if you have git-delta installed
      -- backend = "vim",

      -- 1. Switch the rendering engine to Delta
      backend = "vim",
      -- backend = "delta",

      -- 2. Pass specific styling arguments to the Delta binary
      -- backend_opts = {
      --   delta = {
      --     args = {
      --       "--line-numbers",
      --       "--side-by-side",
      --       -- Allows Delta to dynamically inherit your active Ghostty colorscheme
      --       -- "--theme",
      --       -- "ansi",
      --       -- Disables terminal paging artifacts inside the Neovim float
      --       "--paging",
      --       "never",
      --       -- "--width", "120",
      --       -- "--theme", "Visual Studio Dark+", -- Changes syntax theme if needed
      --     },
      --   },
      -- },
    },
    -- keys = {
    --   {
    --     "<leader>ca",
    --     function()
    --       require("tiny-code-action").code_action({})
    --     end,
    --     mode = { "n", "x" },
    --     desc = "Tiny Code Action",
    --   },
    -- },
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
            preselect = false, -- true,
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
    config = function()
      require("coverage").setup({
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
      })
    end,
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
}

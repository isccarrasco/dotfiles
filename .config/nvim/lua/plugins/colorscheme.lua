return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      transparent_background = true, -- Enables transparency for the main editor window
      flavour = "mocha",
      -- flavour = "macchiato", -- Matches your Ghostty theme flavor
      float = {
        transparent = true, -- Keeps floating popups (Noice, Snacks, Lazy) transparent in Ghostty
        solid = false,
      },
      integrations = {
        blink_cmp = true,
        bufferline = true,
        gitsigns = true,
        which_key = true,
      },
      custom_highlights = function(colors)
        return {
          -- 1. Styles the column 80 vertical indicator bar guide
          -- Using a blend opacity channel prevents it from punching an ugly solid box in your transparent grid
          ColorColumn = { bg = colors.surface0, blend = 15 },

          -- 2. Styles the caret column next to the line numbers
          -- colors.overlay0 is a beautiful, subtle gray native to Catppuccin
          FoldColumn = { fg = colors.overlay0, bg = "NONE" },

          -- 3. Styles the text strip of a collapsed/folded code block
          Folded = { fg = colors.subtext0, bg = "NONE", style = { "italic" } },
        }
      end,
    },
  },

  {
    "samharju/synthweave.nvim",
    lazy = false,
    opts = {
      transparent = true,
    },
  },

  {
    "Shatur/neovim-ayu",
    lazy = false,
    config = function()
      require("ayu").setup({
        mirage = true, -- Set to true to use the mirage variant
        terminal = true,
      })
      -- vim.cmd("colorscheme ayu")
    end,
  },

  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    opts = {
      compile = true, -- enable compiling the theme
      undercurl = true, -- enable undercurls
      commentStyle = { italic = true },
      keywordStyle = { italic = true },
      statementStyle = { bold = true },
      transparent = true, -- set background transparency
      dimInactive = false, -- dim inactive windows
      theme = "wave", -- choose "wave", "dragon", or "lotus"
    },
  },
  -- Configure LazyVim to use Catppuccin
  {
    "LazyVim/LazyVim",
    opts = {
      -- colorscheme = "kanagawa",
      colorscheme = "catppuccin-mocha",
      -- colorscheme = "synthweave",
    },
  },
}

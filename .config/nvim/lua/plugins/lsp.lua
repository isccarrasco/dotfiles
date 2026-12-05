return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        cssls = {},
        -- eslint = {
        --   settings = {
        --     workingDirectories = { mode = "auto" },
        --     format = false,
        --   },
        -- },
        -- vtsls = {
        --   settings = {
        --     vtsls = {
        --       autoUseWorkspaceTsdk = true,
        --     },
        --   },
        -- },
        -- marksman = {},
        -- pyright = {},
        -- jdtls = {},
        -- -- sts6 = {},
        -- sts4 = {},
        ["*"] = {
          keys = {
            {
              "<leader>ca",
              function()
                require("tiny-code-action").code_action({
                  filter = function(action)
                    return action.disabled == nil
                  end,
                })
              end,
              mode = { "n", "x" },
              desc = "Tiny Code Action",
              has = "codeAction",
            },
          },
        },
      },
      -- setup = {
      --   jdtls = function()
      --     return true -- avoid duplicate servers
      --   end,
      -- },
    },
  },
}

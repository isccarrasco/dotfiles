return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = {
        -- delay = 30,
        virt_text = true,
        virt_text_pos = "eol", -- Shows blame at the end of the line
        delay = 50, -- Appears almost instantly (default is 1000ms)
        ignore_whitespace = false,
      },
      -- Rich VS Code GitLens-style formatting with user & git icons
      current_line_blame_formatter = "   <author> •    <author_time:%R> •  <summary> (<abbrev_sha>)",
      worktrees = {
        {
          toplevel = vim.env.HOME,
          gitdir = vim.env.HOME .. "/.dotfiles",
        },
      },
    },
  },
}

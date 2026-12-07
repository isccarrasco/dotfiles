-- Inline test-coverage gutters (the LazyVim equivalent of IntelliJ's covered/uncovered
-- highlighting). This is NOT related to sonarqube.lua — SonarLint/SonarQube for IDE only
-- shows static-analysis rule violations, never per-line coverage; coverage needs its own
-- report reader. Reads the coverage.xml (Cobertura) produced by:
--   uv run pytest --cov=duckdb_processor --cov-report=xml
-- from duckdb-processor/pyproject.toml's [tool.coverage.*] config.
return {
  {
    "andythigpen/nvim-coverage",
    dependencies = "nvim-lua/plenary.nvim",
    cmd = {
      "Coverage",
      "CoverageLoad",
      "CoverageShow",
      "CoverageHide",
      "CoverageToggle",
      "CoverageSummary",
    },
    keys = {
      { "<leader>tcl", "<cmd>CoverageLoad<cr>", desc = "Coverage: Load" },
      { "<leader>tct", "<cmd>CoverageToggle<cr>", desc = "Coverage: Toggle" },
      { "<leader>tcs", "<cmd>CoverageSummary<cr>", desc = "Coverage: Summary" },
    },
    opts = {
      commands = true, -- :CoverageLoad, :CoverageShow, :CoverageHide, :CoverageToggle, :CoverageSummary
      auto_reload = true, -- Automatically refreshes gutter bars when coverage.xml updates
      highlights = {
        covered = { fg = "#B5CEA8" },
        uncovered = { fg = "#F44747" },
      },
      signs = {
        covered = { text = "▎" },
        uncovered = { text = "▎" },
      },
      lang = {
        python = {
          coverage_file = "coverage.xml",
        },
        java = {
          coverage_file = "target/site/jacoco/jacoco.xml",
        },
        javascript = {
          coverage_file = "coverage/lcov.info",
        },
        typescript = {
          coverage_file = "coverage/lcov.info",
        },
      },
      summary = {
        min_coverage = 70.0,
      },
    },
  },
}

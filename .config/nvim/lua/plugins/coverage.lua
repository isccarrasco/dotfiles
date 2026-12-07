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
    config = function()
      require("coverage").setup({
        commands = true, -- :CoverageLoad, :CoverageShow, :CoverageHide, :CoverageToggle, :CoverageSummary
        lang = {
          python = {
            coverage_file = "coverage.xml",
          },
        },
        summary = {
          min_coverage = 53.0,
        },
      })
    end,
    keys = {
      { "<leader>tcl", "<cmd>CoverageLoad<cr>", desc = "Coverage: Load" },
      { "<leader>tct", "<cmd>CoverageToggle<cr>", desc = "Coverage: Toggle" },
      { "<leader>tcs", "<cmd>CoverageSummary<cr>", desc = "Coverage: Summary" },
    },
  },
}

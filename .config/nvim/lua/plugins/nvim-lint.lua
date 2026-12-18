-- =============================================================================
-- Linting
-- =============================================================================

-- Supplement LSP diagnostics with standalone linters
return {
  "mfussenegger/nvim-lint",
  dependencies = {
    {
      "mason-org/mason.nvim",
      opts = { ensure_installed = { "shellcheck", "swiftlint" } },
    },
  },
  config = function()
    local lint = require("lint")

    lint.linters_by_ft = {
      sh = { "shellcheck" },
      swift = { "swiftlint" },
    }

    vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
      group = vim.api.nvim_create_augroup("config_lint", { clear = true }),
      desc = "Lint files on open and after saving",
      callback = function(event)
        if vim.bo[event.buf].buftype == "" then
          vim.api.nvim_buf_call(event.buf, lint.try_lint)
        end
      end,
    })
  end,
}

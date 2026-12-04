return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      -- goimports already runs gofmt; gopls has gofumpt off, so match that
      go = { "goimports" },
      php = { { "php-cs-fixer", "pint" } },
      blade = { "blade-formatter" },
    },
  },
}

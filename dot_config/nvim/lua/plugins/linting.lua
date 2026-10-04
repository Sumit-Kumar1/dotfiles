return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      -- nvim-lint's built-in golangci-lint args auto-detect v1/v2
      linters_by_ft = {
        go = { "golangcilint" },
      },
    },
  },
}

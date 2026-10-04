return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- installed in mason, would double up with intelephense
        phpantom_lsp = { enabled = false },
        -- deltas from the lang.go extra's defaults (gofumpt/vendor/useany on,
        -- ST1000/ST1020 enabled)
        gopls = {
          settings = {
            gopls = {
              gofumpt = false,
              codelenses = { vendor = false },
              analyses = {
                useany = false,
                ST1000 = false,
                ST1020 = false,
              },
            },
          },
        },
      },
    },
  },
}

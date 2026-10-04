return {
  {
    "ricardoramirezr/blade-nav.nvim",
    ft = { "blade", "php" },
    opts = {
      close_keymaps = true,
    },
  },
  {
    "saghen/blink.cmp",
    opts = {
      sources = {
        per_filetype = {
          blade = { inherit_defaults = true, "blade-nav" },
          php = { inherit_defaults = true, "blade-nav" },
        },
        providers = {
          ["blade-nav"] = { name = "blade-nav", module = "blade-nav.integrations.blink" },
        },
      },
    },
  },
}

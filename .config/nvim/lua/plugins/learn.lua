-- Rust/Zig learning helpers on top of the lang.rust / lang.zig extras
return {
  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        on_attach = function(_, bufnr)
          local function map(lhs, cmd, desc)
            vim.keymap.set("n", lhs, function()
              vim.cmd.RustLsp(cmd)
            end, { buffer = bufnr, desc = desc })
          end
          -- the extra's own maps (<leader>cR, <leader>dr) are replaced by this on_attach
          map("<leader>cR", "codeAction", "Code Action")
          map("<leader>dr", "debuggables", "Rust Debuggables")
          map("<leader>ce", "explainError", "Explain Error (rustc --explain)")
          map("<leader>cE", "renderDiagnostic", "Full rustc Diagnostic")
          map("<leader>cm", "expandMacro", "Expand Macro")
          map("<leader>cD", "openDocs", "Open docs.rs")
        end,
        default_settings = {
          -- clippy teaches idiomatic Rust; runs on save instead of plain `cargo check`
          ["rust-analyzer"] = { check = { command = "clippy" } },
        },
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- zls only reports syntax errors by itself; this surfaces real compile
        -- (type/comptime) errors by running `zig build` on save
        -- zls comes from mise (pinned with zig 0.16.0), not mason
        zls = { mason = false, settings = { zls = { enable_build_on_save = true } } },
      },
    },
  },
}

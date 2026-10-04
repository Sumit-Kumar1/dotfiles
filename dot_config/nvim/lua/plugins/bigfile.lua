-- big/minified JSON (and anything else): snacks.bigfile drops treesitter, LSP, etc.
return {
  "folke/snacks.nvim",
  opts = {
    bigfile = {
      size = 1024 * 1024,
      -- snacks' default setup, plus indent folds + jq maps for JSON
      setup = function(ctx)
        if vim.fn.exists(":NoMatchParen") ~= 0 then
          vim.cmd([[NoMatchParen]])
        end
        local fold = ctx.ft == "json" and "indent" or "manual"
        Snacks.util.wo(0, { foldmethod = fold, foldlevel = 99, statuscolumn = "", conceallevel = 0 })
        vim.b.completion = false
        vim.b.minihipatterns_disable = true
        vim.schedule(function()
          if vim.api.nvim_buf_is_valid(ctx.buf) then
            vim.bo[ctx.buf].syntax = ctx.ft
          end
        end)
        if ctx.ft == "json" then
          vim.keymap.set("n", "<leader>cj", "<cmd>%!jq .<cr>", { buffer = ctx.buf, desc = "jq Pretty" })
          vim.keymap.set("n", "<leader>cJ", "<cmd>%!jq -c .<cr>", { buffer = ctx.buf, desc = "jq Minify" })
        end
      end,
    },
  },
}

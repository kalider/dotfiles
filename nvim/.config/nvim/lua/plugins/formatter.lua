return {
  {
    "nvimtools/none-ls.nvim",
    opts = function(_, opts)
      local nls = require("null-ls")
      opts.sources = vim.list_extend(opts.sources, {
        -- Menggunakan prettier hanya untuk file-file ini
        nls.builtins.formatting.prettier.with({
          filetypes = {
            "javascript",
            "javascriptreact",
            "typescript",
            "typescriptreact",
            "json",
            "css",
            "scss",
            "html",
            "markdown",
            "twig",
          },
        }),
      })
      return opts
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        -- Menjalankan prettier untuk merapikan HTML-nya juga
        twig = { "prettier" },
      },
    },
  },
}

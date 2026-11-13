return {
  "nvimtools/none-ls.nvim",
  opts = function(_, opts)
    -- Membuang phpstan dari daftar diagnostic yang berjalan
    opts.sources = vim.tbl_filter(function(source)
      return source.name ~= "phpstan"
    end, opts.sources or {})
  end,
}

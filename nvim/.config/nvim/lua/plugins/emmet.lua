return {
  -- Tambahkan plugin Emmet
  {
    "mattn/emmet-vim",
    ft = { "html", "css", "php", "tpl" }, -- Aktifkan hanya untuk file HTML dan CSS
    config = function()
      vim.g.user_emmet_settings = {
        html = {
          default_html_doctype = "html",
        },
      }
    end,
  },
}

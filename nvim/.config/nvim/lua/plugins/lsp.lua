return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
        enabled = false,
      },
      servers = {
        phpactor = {
          init_options = {
            ["language_server.diagnostic_outsource"] = false,
          },
        },
      },
    },
  },
}

local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    go = { "gofumpt" },
    rust = { "rustfmt" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    nix = { "nixfmt" },
    qml = { "qmlformat" },
    verilog = { "verible" },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options

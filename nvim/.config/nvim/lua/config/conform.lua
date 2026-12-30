-- conform.nvim configuration for formatting

require('conform').setup({
  formatters_by_ft = {
    lua = { 'stylua' },
    python = { 'ruff_organize_imports', 'ruff_format' },
    go = { 'gofumpt', 'goimports' },
    rust = { 'rustfmt' },
    java = { 'google-java-format' },
    terraform = { 'terraform_fmt' },
    javascript = { 'prettier' },
    typescript = { 'prettier' },
    json = { 'prettier' },
    yaml = { 'prettier' },
    markdown = { 'prettier' },
    ['*'] = { 'codespell' },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_fallback = true,
  },
  notify_on_error = true,
})


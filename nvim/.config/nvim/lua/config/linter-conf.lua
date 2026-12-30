-- nvim-lint configuration

require('lint').linters_by_ft = {
  python = { 'ruff' },
  go = { 'golangcilint' },
  -- rust: none; rust-analyzer already runs clippy (check.command in plugins.lua)
  java = { 'checkstyle' },
  lua = { 'luacheck' },
  sh = { 'shellcheck' },
  javascript = { 'eslint_d' },
  javascriptreact = { 'eslint_d' },
  typescript = { 'eslint_d' },
  typescriptreact = { 'eslint_d' },
  json = { 'jsonlint' },
  yaml = { 'yamllint' },
}

-- Lint on save and on read
vim.api.nvim_create_autocmd({ 'BufWritePost', 'BufReadPost' }, {
  callback = function()
    require('lint').try_lint()
  end,
})

-- Show linters for the current buffer's file type
vim.api.nvim_create_user_command('LintInfo', function()
  local filetype = vim.bo.filetype
  local linters = require('lint').linters_by_ft[filetype]

  if linters then
    print('Linters for ' .. filetype .. ': ' .. table.concat(linters, ', '))
  else
    print('No linters configured for filetype: ' .. filetype)
  end
end, {})

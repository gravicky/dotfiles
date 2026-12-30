-- Neovim configuration entry point
-- Modern best practices for Neovim 0.9+

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load options before plugins
require('options')

-- Load plugins
require('lazy').setup('plugins', {
  install = {
    colorscheme = { 'gruvbox' },
  },
  ui = {
    border = 'rounded',
  },
  change_detection = {
    notify = false,
  },
})

-- Load keymaps
require('keymaps')

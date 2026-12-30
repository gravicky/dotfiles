-- Colorscheme configuration

local colorscheme = 'gruvbox'

local status_ok, _ = pcall(vim.cmd, 'colorscheme ' .. colorscheme)
if not status_ok then
  vim.notify('Colorscheme ' .. colorscheme .. ' not found!', vim.log.levels.WARN)
  return
end

vim.o.background = 'dark' -- or "light" for light mode

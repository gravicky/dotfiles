-- Keymaps configuration

local opts = { noremap = true, silent = true }

-----------------
-- Normal mode --
-----------------

-- Better window navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', vim.tbl_extend('force', opts, { desc = 'Go to left window' }))
vim.keymap.set('n', '<C-j>', '<C-w>j', vim.tbl_extend('force', opts, { desc = 'Go to lower window' }))
vim.keymap.set('n', '<C-k>', '<C-w>k', vim.tbl_extend('force', opts, { desc = 'Go to upper window' }))
vim.keymap.set('n', '<C-l>', '<C-w>l', vim.tbl_extend('force', opts, { desc = 'Go to right window' }))

-- Resize windows
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', vim.tbl_extend('force', opts, { desc = 'Resize window up' }))
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', vim.tbl_extend('force', opts, { desc = 'Resize window down' }))
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', vim.tbl_extend('force', opts, { desc = 'Resize window left' }))
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', vim.tbl_extend('force', opts, { desc = 'Resize window right' }))

-- Better search
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', vim.tbl_extend('force', opts, { desc = 'Clear search highlight' }))

-- Move lines (Ctrl+Alt, not plain Alt — i3 grabs Alt+j/k for window focus)
vim.keymap.set('n', '<C-A-j>', ':m .+1<CR>==', vim.tbl_extend('force', opts, { desc = 'Move line down' }))
vim.keymap.set('n', '<C-A-k>', ':m .-2<CR>==', vim.tbl_extend('force', opts, { desc = 'Move line up' }))

-- Quick save
vim.keymap.set('n', '<C-s>', '<cmd>w<CR>', vim.tbl_extend('force', opts, { desc = 'Save file' }))

-- Join lines without moving cursor
vim.keymap.set('n', 'J', 'mzJ`z', vim.tbl_extend('force', opts, { desc = 'Join lines (keep cursor)' }))

-- Centered scrolling
vim.keymap.set('n', '<C-d>', '<C-d>zz', vim.tbl_extend('force', opts, { desc = 'Scroll down (centered)' }))
vim.keymap.set('n', '<C-u>', '<C-u>zz', vim.tbl_extend('force', opts, { desc = 'Scroll up (centered)' }))
vim.keymap.set('n', 'n', 'nzzzv', vim.tbl_extend('force', opts, { desc = 'Next search result (centered)' }))
vim.keymap.set('n', 'N', 'Nzzzv', vim.tbl_extend('force', opts, { desc = 'Prev search result (centered)' }))

-- Alternate buffer
vim.keymap.set('n', '<leader><leader>', '<C-^>', vim.tbl_extend('force', opts, { desc = 'Alternate buffer' }))

-- Quickfix navigation
vim.keymap.set('n', ']q', '<cmd>cnext<CR>zz', vim.tbl_extend('force', opts, { desc = 'Next quickfix item' }))
vim.keymap.set('n', '[q', '<cmd>cprev<CR>zz', vim.tbl_extend('force', opts, { desc = 'Prev quickfix item' }))

-----------------
-- Visual mode --
-----------------

-- Stay in indent mode
vim.keymap.set('v', '<', '<gv', vim.tbl_extend('force', opts, { desc = 'Indent left' }))
vim.keymap.set('v', '>', '>gv', vim.tbl_extend('force', opts, { desc = 'Indent right' }))

-- Move lines in visual mode (Ctrl+Alt — see note above)
vim.keymap.set('v', '<C-A-j>', ":m '>+1<CR>gv=gv", vim.tbl_extend('force', opts, { desc = 'Move selection down' }))
vim.keymap.set('v', '<C-A-k>', ":m '<-2<CR>gv=gv", vim.tbl_extend('force', opts, { desc = 'Move selection up' }))

-- Paste without yanking
vim.keymap.set('v', 'p', '"_dP', vim.tbl_extend('force', opts, { desc = 'Paste without yanking' }))

-----------------
-- Terminal mode --
-----------------

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', vim.tbl_extend('force', opts, { desc = 'Exit terminal mode' }))

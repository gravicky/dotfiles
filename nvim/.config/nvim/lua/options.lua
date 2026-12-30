-- Neovim options configuration
-- Modern best practices for Neovim 0.11+

-- Leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Clipboard
vim.opt.clipboard = 'unnamedplus' -- Use system clipboard

-- Completion
vim.opt.completeopt = { 'menu', 'menuone', 'noselect' } -- Better completion experience

-- Mouse
vim.opt.mouse = 'a' -- Enable mouse in all modes

-- Tab/Indentation
vim.opt.tabstop = 4 -- Number of visual spaces per TAB
vim.opt.softtabstop = 4 -- Number of spaces in tab when editing
vim.opt.shiftwidth = 4 -- Number of spaces to use for autoindent
vim.opt.expandtab = true -- Convert tabs to spaces
vim.opt.smartindent = true -- Smart autoindenting when starting a new line
vim.opt.autoindent = true -- Copy indent from current line when starting a new line

-- UI Configuration
vim.opt.number = true -- Show line numbers
vim.opt.relativenumber = true -- Show relative line numbers
vim.opt.cursorline = true -- Highlight the line with the cursor
vim.opt.cursorcolumn = false -- Don't highlight the column with the cursor
vim.opt.splitbelow = true -- New horizontal splits open below
vim.opt.splitright = true -- New vertical splits open to the right
vim.opt.termguicolors = true -- Enable 24-bit RGB color in the TUI
vim.opt.showmode = false -- Don't show mode (handled by statusline)
vim.opt.signcolumn = 'yes' -- Always show the sign column
vim.opt.scrolloff = 8 -- Minimum number of lines to keep above/below cursor
vim.opt.sidescrolloff = 8 -- Minimum number of columns to keep left/right of cursor
vim.opt.wrap = false -- Don't wrap lines
vim.opt.linebreak = true -- Wrap lines at 'breakat' characters
vim.opt.showbreak = '↪ ' -- Character to show at the start of wrapped lines

-- Search
vim.opt.incsearch = true -- Show search matches as you type
vim.opt.hlsearch = true -- Highlight search matches
vim.opt.ignorecase = true -- Ignore case in searches
vim.opt.smartcase = true -- Override ignorecase if search contains uppercase

-- Performance
vim.opt.updatetime = 250 -- Faster completion
vim.opt.timeoutlen = 300 -- Time to wait for a mapped sequence to complete
vim.opt.ttimeoutlen = 10 -- Time to wait for a key code sequence to complete

-- File handling
vim.opt.encoding = 'utf-8' -- Character encoding
vim.opt.fileencoding = 'utf-8' -- File encoding
vim.opt.swapfile = false -- Don't create swap files
vim.opt.backup = false -- Don't create backup files
vim.opt.writebackup = false -- Don't create backup files while editing
vim.opt.undofile = true -- Enable persistent undo
vim.opt.undodir = vim.fn.stdpath('state') .. '/undo' -- Undo directory

-- Folding (treesitter-based)
vim.opt.foldmethod = 'expr'
vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.opt.foldlevel = 99 -- Don't fold by default
vim.opt.foldenable = true -- Enable folding

-- Wildmenu
vim.opt.wildmenu = true -- Enhanced command-line completion
vim.opt.wildmode = 'longest:full,full' -- Command-line completion mode

-- Statusline
vim.opt.laststatus = 3 -- Global statusline
vim.opt.cmdheight = 1 -- Command-line height

-- Display
vim.opt.showcmd = false -- Don't show (partial) command in the last line
vim.opt.ruler = false -- Don't show cursor position
vim.opt.conceallevel = 0 -- Don't conceal text
vim.opt.pumheight = 10 -- Maximum height of popup menu

-- Filetype
vim.cmd('autocmd BufRead,BufNewFile *.conf set filetype=conf')

-- Better diff
vim.opt.diffopt:append({ 'linematch:60' })

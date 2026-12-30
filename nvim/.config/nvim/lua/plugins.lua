-- Lazy.nvim plugin specs

return {
  -- Colorscheme
  {
    'ellisonleao/gruvbox.nvim',
    priority = 1000,
    config = function()
      require('gruvbox').setup({
        terminal_colors = true,
        undercurl = true,
        underline = true,
        bold = true,
        italic = {
          strings = true,
          emphasis = true,
          comments = true,
          operators = false,
          folds = true,
        },
        strikethrough = true,
        invert_selection = false,
        invert_signs = false,
        invert_tabline = false,
        invert_intend_guides = false,
        inverse = true,
        contrast = '',
        palette_overrides = {},
        overrides = {},
        dim_inactive = false,
        transparent_mode = false,
      })
      require('colorscheme')
    end,
  },

  -- LSP Configuration
  {
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = {
      { 'williamboman/mason.nvim' },
      { 'williamboman/mason-lspconfig.nvim' },
      { 'hrsh7th/cmp-nvim-lsp' },
    },
    config = function()
      require('mason-lsp-conf')
    end,
  },

  -- Mason - LSP installer
  {
    'williamboman/mason.nvim',
    build = ':MasonUpdate',
    cmd = 'Mason',
    config = function()
      require('mason').setup({
        ui = {
          icons = {
            package_installed = '✓',
            package_pending = '➜',
            package_uninstalled = '✗',
          },
        },
      })
    end,
  },

  -- Mason LSP Config
  {
    'williamboman/mason-lspconfig.nvim',
    dependencies = { 'mason.nvim' },
    config = function()
      require('mason-lspconfig').setup({
        ensure_installed = { 'pyright', 'gopls', 'lua_ls', 'rust_analyzer', 'terraformls', 'jdtls' },
        -- v2 auto-runs vim.lsp.enable() for installed servers; rustaceanvim owns Rust,
        -- so without this a second rust-analyzer attaches to every .rs buffer.
        automatic_enable = { exclude = { 'rust_analyzer' } },
      })
    end,
  },

  -- Linting
  {
    'mfussenegger/nvim-lint',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      require('config.linter-conf')
    end,
  },

  {
    'rshkarin/mason-nvim-lint',
    event = 'VeryLazy',
    dependencies = { 'mason.nvim', 'nvim-lint' },
    config = function()
      require('mason-nvim-lint').setup({
        ensure_installed = {},
        automatic_installation = true,
        quiet_mode = true,
      })
    end,
  },

  -- Formatting
  {
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    cmd = { 'ConformInfo' },
    keys = {
      {
        '<leader>f',
        function()
          require('conform').format({ async = true, lsp_fallback = true })
        end,
        mode = '',
        desc = '[F]ormat buffer',
      },
    },
    config = function()
      require('config.conform')
    end,
  },

  -- Completion
  {
    'hrsh7th/nvim-cmp',
    event = 'InsertEnter',
    dependencies = {
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-buffer',
      'hrsh7th/cmp-path',
      'hrsh7th/cmp-cmdline',
      'L3MON4D3/LuaSnip',
      'saadparwaiz1/cmp_luasnip',
    },
    config = function()
      require('config.nvim-cmp')
    end,
  },

  {
    'hrsh7th/cmp-nvim-lsp',
    dependencies = { 'nvim-cmp' },
  },

  {
    'hrsh7th/cmp-buffer',
    dependencies = { 'nvim-cmp' },
  },

  {
    'hrsh7th/cmp-path',
    dependencies = { 'nvim-cmp' },
  },

  {
    'hrsh7th/cmp-cmdline',
    dependencies = { 'nvim-cmp' },
  },

  -- Snippets
  {
    'L3MON4D3/LuaSnip',
    build = 'make install_jsregexp',
    dependencies = {
      'nvim-cmp',
      'rafamadriz/friendly-snippets',
    },
    config = function()
      require('config.luasnip')
    end,
  },

  {
    'rafamadriz/friendly-snippets',
    dependencies = { 'LuaSnip' },
  },

  {
    'saadparwaiz1/cmp_luasnip',
    dependencies = { 'nvim-cmp', 'LuaSnip' },
  },

  -- Autopairs
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    dependencies = { 'nvim-cmp' },
    config = function()
      require('config.autopairs')
    end,
  },

  -- Comments
  {
    'numToStr/Comment.nvim',
    keys = {
      { 'gcc', mode = 'n', desc = 'Comment toggle current line' },
      { 'gc', mode = { 'n', 'o' }, desc = 'Comment toggle linewise' },
      { 'gc', mode = 'x', desc = 'Comment toggle linewise (visual)' },
      { 'gbc', mode = 'n', desc = 'Comment toggle current block' },
      { 'gb', mode = { 'n', 'o' }, desc = 'Comment toggle blockwise' },
      { 'gb', mode = 'x', desc = 'Comment toggle blockwise (visual)' },
      { 'gco', mode = 'n', desc = 'Add comment line below' },
      { 'gcO', mode = 'n', desc = 'Add comment line above' },
      { 'gcA', mode = 'n', desc = 'Add comment at end of line' },
    },
    config = function()
      require('config.comment')
    end,
  },

  -- Telescope
  {
    'nvim-telescope/telescope.nvim',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    cmd = 'Telescope',
    keys = {
      { '<leader>ff', '<cmd>Telescope find_files<cr>', desc = 'Find files' },
      { '<leader>fa', '<cmd>Telescope find_files hidden=true no_ignore=true no_ignore_parent=true<cr>', desc = 'Find all files (hidden + gitignored)' },
      { '<leader>fg', '<cmd>Telescope live_grep<cr>', desc = 'Live grep' },
      { '<leader>fb', '<cmd>Telescope buffers<cr>', desc = 'Buffers' },
      { '<leader>fh', '<cmd>Telescope help_tags<cr>', desc = 'Help tags' },
      { '<leader>fd', '<cmd>Telescope diagnostics<cr>', desc = 'Diagnostics' },
      { '<leader>fr', '<cmd>Telescope lsp_references<cr>', desc = 'LSP references' },
      { '<leader>fo', '<cmd>Telescope oldfiles<cr>', desc = 'Recent files' },
      { '<leader>f.', '<cmd>Telescope resume<cr>', desc = 'Resume last picker' },
      { '<leader>fs', '<cmd>Telescope lsp_document_symbols<cr>', desc = 'Document symbols' },
      { '<leader>fw', '<cmd>Telescope lsp_workspace_symbols<cr>', desc = 'Workspace symbols' },
    },
    config = function()
      local actions = require('telescope.actions')
      require('telescope').setup({
        defaults = {
          mappings = {
            i = {
              ['<C-j>'] = actions.move_selection_next,
              ['<C-k>'] = actions.move_selection_previous,
              ['<C-u>'] = actions.preview_scrolling_up,
              ['<C-d>'] = actions.preview_scrolling_down,
            },
          },
        },
      })
      require('telescope').load_extension('fzf')
    end,
  },

  { 'nvim-lua/plenary.nvim' },

  -- Treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = {
      'nvim-treesitter/nvim-treesitter-textobjects',
    },
    config = function()
      -- Install parsers (new nvim-treesitter API — highlight/indent are built into Neovim 0.11+)
      require('nvim-treesitter').setup()
      vim.cmd([[
        TSInstall! lua python go rust java
        TSInstall! javascript typescript tsx json yaml markdown bash
        TSInstall! terraform toml dockerfile
      ]])

      -- Textobjects: on the `main` branch, setup() only accepts options.
      -- Keymaps must be created manually — passing a `keymaps` table to
      -- setup() is silently ignored (that's why daf/vaf/]m/<leader>a did nothing).
      require('nvim-treesitter-textobjects').setup({
        select = { lookahead = true },
        move = { set_jumps = true },
      })

      local select = require('nvim-treesitter-textobjects.select')
      local move = require('nvim-treesitter-textobjects.move')
      local swap = require('nvim-treesitter-textobjects.swap')

      -- Select around/inside, operator-pending + visual: daf, vif, cic, yaa, ...
      local selects = {
        ['af'] = { '@function.outer', 'around function' },
        ['if'] = { '@function.inner', 'inside function' },
        ['ac'] = { '@class.outer', 'around class' },
        ['ic'] = { '@class.inner', 'inside class' },
        ['aa'] = { '@parameter.outer', 'around argument' },
        ['ia'] = { '@parameter.inner', 'inside argument' },
      }
      for lhs, spec in pairs(selects) do
        vim.keymap.set({ 'x', 'o' }, lhs, function()
          select.select_textobject(spec[1], 'textobjects')
        end, { desc = 'Select ' .. spec[2] })
      end

      -- Move between functions/classes: ]m [m ]M [M ]] [[ ][ []
      local moves = {
        { fn = 'goto_next_start', key = ']m', query = '@function.outer', desc = 'Next function start' },
        { fn = 'goto_next_end', key = ']M', query = '@function.outer', desc = 'Next function end' },
        { fn = 'goto_previous_start', key = '[m', query = '@function.outer', desc = 'Prev function start' },
        { fn = 'goto_previous_end', key = '[M', query = '@function.outer', desc = 'Prev function end' },
        { fn = 'goto_next_start', key = ']]', query = '@class.outer', desc = 'Next class start' },
        { fn = 'goto_next_end', key = '][', query = '@class.outer', desc = 'Next class end' },
        { fn = 'goto_previous_start', key = '[[', query = '@class.outer', desc = 'Prev class start' },
        { fn = 'goto_previous_end', key = '[]', query = '@class.outer', desc = 'Prev class end' },
      }
      for _, m in ipairs(moves) do
        vim.keymap.set({ 'n', 'x', 'o' }, m.key, function()
          move[m.fn](m.query, 'textobjects')
        end, { desc = m.desc })
      end

      -- Swap arguments: <leader>a next, <leader>A previous
      vim.keymap.set('n', '<leader>a', function()
        swap.swap_next('@parameter.inner')
      end, { desc = 'Swap with next argument' })
      vim.keymap.set('n', '<leader>A', function()
        swap.swap_previous('@parameter.inner')
      end, { desc = 'Swap with prev argument' })
    end,
  },

  { 'nvim-treesitter/nvim-treesitter-textobjects' },

  -- File explorer
  {
    'nvim-tree/nvim-tree.lua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    keys = {
      { '<C-n>', '<cmd>NvimTreeToggle<cr>', desc = 'Toggle file explorer' },
      { '<leader>nf', '<cmd>NvimTreeFindFile<cr>', desc = 'Reveal current file in explorer' },
    },
    config = function()
      require('config.nvimtree')
    end,
  },

  { 'nvim-tree/nvim-web-devicons' },

  -- Git signs (inline git diff + hunk operations)
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      require('gitsigns').setup({
        signs = {
          add = { text = '│' },
          change = { text = '│' },
          delete = { text = '_' },
          topdelete = { text = '‾' },
          changedelete = { text = '~' },
        },
        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns
          local function map(mode, l, r, desc)
            vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
          end
          map('n', ']h', gs.next_hunk, 'Next git hunk')
          map('n', '[h', gs.prev_hunk, 'Prev git hunk')
          map('n', '<leader>hs', gs.stage_hunk, 'Stage hunk')
          map('n', '<leader>hr', gs.reset_hunk, 'Reset hunk')
          map('n', '<leader>hp', gs.preview_hunk, 'Preview hunk')
          map('n', '<leader>hb', function() gs.blame_line({ full = true }) end, 'Blame line')
          map('n', '<leader>hd', gs.diffthis, 'Diff this')
          map('n', '<leader>hS', gs.stage_buffer, 'Stage buffer')
          map('n', '<leader>hu', gs.undo_stage_hunk, 'Undo stage hunk')
          -- Visual mode: stage/reset only the selected lines (partial hunk)
          map('v', '<leader>hs', function()
            gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
          end, 'Stage selected lines')
          map('v', '<leader>hr', function()
            gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
          end, 'Reset selected lines')
          -- Hunk text object: vih / dih / cih operate on the hunk under cursor
          map({ 'o', 'x' }, 'ih', ':<C-U>Gitsigns select_hunk<CR>', 'Select hunk')
        end,
      })
    end,
  },

  -- Which-key (keybinding popup)
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    config = function()
      require('which-key').setup()
    end,
  },

  -- Flash (jump anywhere in 2 keystrokes)
  {
    'folke/flash.nvim',
    event = 'VeryLazy',
    keys = {
      { 's', mode = { 'n', 'x', 'o' }, function() require('flash').jump() end, desc = 'Flash jump' },
      { 'S', mode = { 'n', 'x', 'o' }, function() require('flash').treesitter() end, desc = 'Flash treesitter select' },
    },
    config = function()
      require('flash').setup()
      vim.api.nvim_set_hl(0, 'FlashLabel', { bg = '#cc241d', fg = '#ebdbb2', bold = true })
    end,
  },

  -- Trouble (diagnostics panel)
  {
    'folke/trouble.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    cmd = 'Trouble',
    keys = {
      { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Project diagnostics' },
      { '<leader>xd', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Buffer diagnostics' },
      { '<leader>xq', '<cmd>Trouble qflist toggle<cr>', desc = 'Quickfix list' },
    },
  },

  -- Todo Comments
  {
    'folke/todo-comments.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
    event = { 'BufReadPre', 'BufNewFile' },
    keys = {
      { ']t', function() require('todo-comments').jump_next() end, desc = 'Next TODO comment' },
      { '[t', function() require('todo-comments').jump_prev() end, desc = 'Prev TODO comment' },
      { '<leader>xt', '<cmd>Trouble todo toggle<cr>', desc = 'TODOs in Trouble' },
      { '<leader>ft', '<cmd>TodoTelescope<cr>', desc = 'Find TODOs' },
    },
    config = function()
      require('todo-comments').setup()
    end,
  },

  -- Lualine (statusline)
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    event = 'VeryLazy',
    config = function()
      require('lualine').setup({ options = { theme = 'gruvbox' } })
    end,
  },

  -- Surround (cs, ds, ys operations)
  {
    'kylechui/nvim-surround',
    version = '*',
    event = 'VeryLazy',
    config = function()
      require('nvim-surround').setup()
    end,
  },

  -- Bufferline (buffer tabs)
  {
    'akinsho/bufferline.nvim',
    version = '*',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    event = 'VeryLazy',
    keys = {
      { '<S-h>', '<cmd>BufferLineCyclePrev<cr>', desc = 'Prev buffer' },
      { '<S-l>', '<cmd>BufferLineCycleNext<cr>', desc = 'Next buffer' },
      { '<leader>bd', '<cmd>bdelete<cr>', desc = 'Close buffer' },
      { '<leader>bD', '<cmd>bdelete!<cr>', desc = 'Force close buffer' },
    },
    config = function()
      require('bufferline').setup()
    end,
  },

  -- Fidget (LSP progress indicator)
  {
    'j-hui/fidget.nvim',
    event = 'LspAttach',
    config = function()
      require('fidget').setup()
    end,
  },

  -- Indent guides
  {
    'lukas-reineke/indent-blankline.nvim',
    main = 'ibl',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      require('ibl').setup()
    end,
  },

  -- Rust tooling (wraps rust_analyzer: runnables, debuggables, macro expand, etc.)
  {
    'mrcjkb/rustaceanvim',
    version = '^5',
    ft = { 'rust' },
    init = function()
      local lsp = require('config.lsp-shared')
      vim.g.rustaceanvim = {
        server = {
          on_attach = function(client, bufnr)
            lsp.on_attach(client, bufnr)
            local function map(lhs, cmd, desc)
              vim.keymap.set('n', lhs, '<cmd>RustLsp ' .. cmd .. '<cr>', { buffer = bufnr, silent = true, desc = desc })
            end
            map('<leader>rr', 'runnables', 'Rust: runnables')
            map('<leader>rt', 'testables', 'Rust: testables')
            map('<leader>rm', 'expandMacro', 'Rust: expand macro')
            map('<leader>re', 'explainError current', 'Rust: explain error')
            map('<leader>rd', 'renderDiagnostic current', 'Rust: render diagnostic')
            map('<leader>ro', 'openDocs', 'Rust: open docs.rs')
            map('<leader>rc', 'openCargo', 'Rust: open Cargo.toml')
          end,
          capabilities = lsp.capabilities,
          default_settings = {
            ['rust-analyzer'] = {
              cargo = { allFeatures = true },
              check = { command = 'clippy' },
              procMacro = { enable = true },
              inlayHints = {
                bindingModeHints = { enable = false },
                closureReturnTypeHints = { enable = 'never' },
                lifetimeElisionHints = { enable = 'never' },
              },
            },
          },
        },
      }
    end,
  },

  -- Debugging (DAP) — codelldb adapter; rustaceanvim drives Rust debugging
  {
    'mfussenegger/nvim-dap',
    keys = {
      { '<leader>db', desc = 'DAP: toggle breakpoint' },
      { '<leader>dc', desc = 'DAP: continue / start' },
      { '<leader>du', desc = 'DAP: toggle UI' },
    },
    dependencies = {
      { 'rcarriga/nvim-dap-ui', dependencies = { 'nvim-neotest/nvim-nio' } },
      { 'jay-babu/mason-nvim-dap.nvim', dependencies = { 'mason.nvim' } },
    },
    config = function()
      require('config.dap')
    end,
  },

  -- Markdown Preview
  {
    'iamcco/markdown-preview.nvim',
    cmd = { 'MarkdownPreviewToggle', 'MarkdownPreview', 'MarkdownPreviewStop' },
    build = 'cd app && npm install',
    init = function()
      vim.g.mkdp_filetypes = { 'markdown' }
    end,
    ft = { 'markdown' },
    keys = {
      { '<leader>mp', '<cmd>MarkdownPreviewToggle<cr>', desc = 'Toggle markdown preview' },
    },
  },
}

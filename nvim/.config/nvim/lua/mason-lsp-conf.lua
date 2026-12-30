-- LSP Configuration
-- Neovim 0.11+

-- Diagnostic configuration
vim.diagnostic.config({
  virtual_text = {
    prefix = '●',
    source = 'if_many',
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '✗',
      [vim.diagnostic.severity.WARN] = '⚠',
      [vim.diagnostic.severity.HINT] = '➤',
      [vim.diagnostic.severity.INFO] = 'ℹ',
    },
  },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    focusable = false,
    style = 'minimal',
    border = 'rounded',
    source = true,
    header = '',
    prefix = '',
  },
})

-- Diagnostic keymaps
local opts = { noremap = true, silent = true }
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, vim.tbl_extend('force', opts, { desc = 'Open diagnostic float' }))
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, vim.tbl_extend('force', opts, { desc = 'Set location list' }))

-- Shared on_attach + capabilities (also used by rustaceanvim for Rust)
local lsp = require('config.lsp-shared')

-- Common configuration for all servers
local common_config = {
  on_attach = lsp.on_attach,
  capabilities = lsp.capabilities,
}

-- Configure each language server
local servers = {
  pyright = {
    settings = {},
  },
  gopls = {
    settings = {},
  },
  lua_ls = {
    settings = {
      Lua = {
        runtime = {
          version = 'LuaJIT',
        },
        diagnostics = {
          globals = { 'vim' },
        },
        workspace = {
          library = vim.api.nvim_get_runtime_file('', true),
          checkThirdParty = false,
        },
        telemetry = {
          enable = false,
        },
      },
    },
  },
  -- NOTE: rust_analyzer is intentionally NOT configured here.
  -- rustaceanvim (see plugins.lua) manages the Rust LSP itself; starting it
  -- here too would attach a second, conflicting client.
  jdtls = {
    settings = {},
  },
  terraformls = {
    settings = {
      terraform = {
        logFilePath = vim.fn.expand('$HOME/tf.log'),
      },
    },
  },
}

-- Setup each server
for server, config in pairs(servers) do
  vim.lsp.config(server, vim.tbl_deep_extend('force', common_config, {
    settings = config.settings or {},
  }))
  vim.lsp.enable(server)
end

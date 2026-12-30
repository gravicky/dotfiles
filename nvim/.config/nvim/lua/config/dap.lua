-- Debugging: nvim-dap + nvim-dap-ui
-- codelldb (the debug adapter) is installed via mason-nvim-dap.
-- For Rust, rustaceanvim wires up debugging on top of this automatically
-- (`:RustLsp debuggables` / `<leader>dc` on a debuggable target).

local dap = require('dap')
local dapui = require('dapui')

require('mason-nvim-dap').setup({
  ensure_installed = { 'codelldb' },
  automatic_installation = true,
  handlers = {
    function(config)
      require('mason-nvim-dap').default_setup(config)
    end,
  },
})

dapui.setup()

-- Open the UI automatically when a session starts, close it when it ends.
dap.listeners.before.attach.dapui_config = function() dapui.open() end
dap.listeners.before.launch.dapui_config = function() dapui.open() end
dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

-- Gutter signs
vim.fn.sign_define('DapBreakpoint', { text = '●', texthl = 'DiagnosticError', linehl = '', numhl = '' })
vim.fn.sign_define('DapBreakpointCondition', { text = '◆', texthl = 'DiagnosticWarn', linehl = '', numhl = '' })
vim.fn.sign_define('DapStopped', { text = '▶', texthl = 'DiagnosticOk', linehl = 'Visual', numhl = '' })

-- Keymaps (all under <leader>d)
local map = vim.keymap.set
map('n', '<leader>db', dap.toggle_breakpoint, { desc = 'DAP: toggle breakpoint' })
map('n', '<leader>dB', function()
  dap.set_breakpoint(vim.fn.input('Breakpoint condition: '))
end, { desc = 'DAP: conditional breakpoint' })
map('n', '<leader>dc', dap.continue, { desc = 'DAP: continue / start' })
map('n', '<leader>di', dap.step_into, { desc = 'DAP: step into' })
map('n', '<leader>do', dap.step_over, { desc = 'DAP: step over' })
map('n', '<leader>dO', dap.step_out, { desc = 'DAP: step out' })
map('n', '<leader>dr', dap.repl.toggle, { desc = 'DAP: toggle REPL' })
map('n', '<leader>du', dapui.toggle, { desc = 'DAP: toggle UI' })
map('n', '<leader>dt', dap.terminate, { desc = 'DAP: terminate session' })
map('n', '<leader>dl', dap.run_last, { desc = 'DAP: run last' })
map({ 'n', 'v' }, '<leader>de', function()
  require('dapui').eval()
end, { desc = 'DAP: eval expression' })

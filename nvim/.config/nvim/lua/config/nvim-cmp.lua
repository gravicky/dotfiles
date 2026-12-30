-- nvim-cmp configuration with modern best practices

local cmp = require('cmp')
local luasnip = require('luasnip')

-- Helper function to check if there are words before cursor
local has_words_before = function()
  local line, col = unpack(vim.api.nvim_win_get_cursor(0))
  return col ~= 0 and vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]:sub(col, col):match('%s') == nil
end

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    -- Use <C-b/f> to scroll the docs
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    -- Use <C-k/j> to switch in items
    ['<C-k>'] = cmp.mapping.select_prev_item(),
    ['<C-j>'] = cmp.mapping.select_next_item(),
    -- Use <CR>(Enter) to confirm selection
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    -- Use <C-Space> to trigger completion
    ['<C-Space>'] = cmp.mapping.complete(),
    -- Use <C-e> to abort completion
    ['<C-e>'] = cmp.mapping.abort(),
    -- Super Tab
    ['<Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      elseif has_words_before() then
        cmp.complete()
      else
        fallback()
      end
    end, { 'i', 's' }),
    ['<S-Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { 'i', 's' }),
  }),
  formatting = {
    fields = { 'kind', 'abbr', 'menu' },
    format = function(entry, vim_item)
      -- Kind icons
      local kind_icons = {
        Text = '󰉿',
        Method = '󰆧',
        Function = '󰊕',
        Constructor = '󰆧',
        Field = '󰇽',
        Variable = '󰂡',
        Class = '󰠱',
        Interface = '󰠱',
        Module = '󰆧',
        Property = '󰇽',
        Unit = '󰑭',
        Value = '󰎠',
        Enum = '󰒻',
        Keyword = '󰌋',
        Snippet = '󰆐',
        Color = '󰏘',
        File = '󰈔',
        Reference = '󰈇',
        Folder = '󰉋',
        EnumMember = '󰒻',
        Constant = '󰏿',
        Struct = '󰙅',
        Event = '󰆧',
        Operator = '󰆕',
        TypeParameter = '󰊄',
      }
      vim_item.kind = string.format('%s %s', kind_icons[vim_item.kind] or '', vim_item.kind or '')
      -- Source
      vim_item.menu = ({
        nvim_lsp = '[LSP]',
        luasnip = '[Snippet]',
        buffer = '[Buffer]',
        path = '[Path]',
        cmdline = '[Cmd]',
      })[entry.source.name]
      return vim_item
    end,
  },
  sources = cmp.config.sources({
    { name = 'nvim_lsp', priority = 1000 },
    { name = 'luasnip', priority = 750 },
    { name = 'buffer', priority = 500 },
    { name = 'path', priority = 250 },
  }),
  window = {
    completion = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },
  experimental = {
    ghost_text = {
      hl_group = 'CmpGhostText',
    },
  },
})

-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore)
cmp.setup.cmdline({ '/', '?' }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = {
    { name = 'buffer' },
  },
})

-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore)
cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = 'path' },
  }, {
    { name = 'cmdline' },
  }),
})

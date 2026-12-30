-- LuaSnip snippets configuration

require('luasnip').setup({
  history = true,
  delete_check_events = 'TextChanged',
  update_events = 'TextChanged,TextChangedI',
})

-- Load snippets from friendly-snippets
require('luasnip.loaders.from_vscode').lazy_load()

-- Custom snippets can be added here
-- Example:
-- local luasnip = require('luasnip')
-- local s = luasnip.snippet
-- local t = luasnip.text_node
-- local i = luasnip.insert_node
--
-- luasnip.add_snippets('all', {
--   s('trigger', {
--     t('Text to insert'),
--     i(1, 'placeholder'),
--   }),
-- })


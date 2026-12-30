# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a Lua-based Neovim configuration using [lazy.nvim](https://github.com/folke/lazy.nvim) as the plugin manager. All configuration is in `lua/`. Targets Neovim 0.11+.

## Structure

- `init.lua` — Entry point: bootstraps lazy.nvim, then loads options → plugins → keymaps
- `lua/plugins.lua` — All plugin specs (lazy.nvim format)
- `lua/options.lua` — Neovim settings (leader=Space, 4-space tabs, relative line numbers, no swap/backup, persistent undo, treesitter folding)
- `lua/keymaps.lua` — All keybindings organized by mode
- `lua/mason-lsp-conf.lua` — LSP setup, diagnostics config, and buffer-local LSP keymaps
- `lua/colorscheme.lua` — Gruvbox dark colorscheme
- `lua/config/` — Plugin-specific configs: `nvim-cmp.lua`, `conform.lua`, `linter-conf.lua`, `autopairs.lua`, `luasnip.lua`, `comment.lua`, `nvimtree.lua`

## Plugin Architecture

Plugins are defined in `lua/plugins.lua` with lazy-loading via events/commands/keys. Complex plugins delegate to `lua/config/<plugin>.lua`.

**LSP stack:** nvim-lspconfig + mason.nvim + mason-lspconfig
**Completion:** nvim-cmp + LuaSnip + friendly-snippets
**Formatting:** conform.nvim (format-on-save, 500ms timeout, LSP fallback) — sole formatter, LSP `<leader>f` removed to avoid conflict
**Linting:** nvim-lint (auto-lints on BufWritePost + BufReadPost)
**Navigation:** Flash (2-keystroke jumps), Telescope + fzf-native, treesitter-textobjects
**Git:** gitsigns.nvim (hunk operations), lazygit via i3 terminal
**Terminal:** User manages terminals via i3 window manager, not inside Neovim

## Language Support

| Language | LSP | Formatter | Linter |
|----------|-----|-----------|--------|
| Python | pyright | ruff (format + organize imports) | ruff |
| Go | gopls | gofumpt, goimports | golangcilint |
| Rust | rust-analyzer (via rustaceanvim only) | rustfmt | clippy (via rust-analyzer check) |
| Java | jdtls | google-java-format | checkstyle |
| Lua | lua_ls | stylua | luacheck |
| Terraform | terraformls | terraform_fmt | — |
| JS/TS/JSX/TSX | — | prettier | eslint_d |
| Shell | — | — | shellcheck |

## Key Keybindings

### General
- Leader: `<Space>`
- Window navigation: `Ctrl+hjkl`
- Window resize: `Ctrl+Arrow keys`
- Save: `Ctrl+s`
- Clear search: `Esc`
- Move lines: `Ctrl+Alt+j/k` (plain `Alt+j/k` is reserved by i3 for window focus)
- Alternate buffer: `<leader><leader>`
- Quickfix: `]q` / `[q`
- Centered scroll: `Ctrl+d/u` (auto-centered)

### LSP
- `gd` definition, `gD` declaration, `gi` implementation
- `K` hover, `<leader>k` signature help, `Ctrl+k` signature help (insert mode)
- `<leader>rn` rename, `<leader>ca` code action
- `<leader>D` type definition
- `gr` references (via Telescope)
- `<leader>f` format (via conform.nvim)
- `<leader>e` diagnostic float, `[d`/`]d` prev/next diagnostic

### Telescope
- `<leader>ff` find files, `<leader>fa` find all files (hidden + gitignored), `<leader>fg` live grep, `<leader>fb` buffers
- `<leader>fh` help, `<leader>fd` diagnostics, `<leader>fr` LSP references
- `<leader>fo` recent files, `<leader>f.` resume last picker
- `<leader>fs` document symbols, `<leader>fw` workspace symbols
- `<leader>ft` find TODOs

### Treesitter Text Objects
- `vaf`/`vif` select around/inside function
- `vac`/`vic` select around/inside class
- `vaa`/`via` select around/inside argument
- `]m`/`[m` next/prev function, `]]`/`[[` next/prev class
- `<leader>a`/`<leader>A` swap argument forward/backward

### Git (gitsigns)
- `]h`/`[h` next/prev hunk
- `<leader>hs` stage hunk, `<leader>hr` reset hunk, `<leader>hp` preview hunk
- `<leader>hb` blame line, `<leader>hd` diff this
- `<leader>hS` stage buffer, `<leader>hu` undo stage hunk

### Buffers
- `Shift+h`/`Shift+l` prev/next buffer
- `<leader>bd` close buffer, `<leader>bD` force close buffer

### Navigation
- `s` Flash jump (2-keystroke), `S` Flash treesitter select
- `<C-n>` toggle file explorer, `<leader>nf` reveal current file
- `]t`/`[t` next/prev TODO comment

### Other
- `<leader>xx` project diagnostics (Trouble), `<leader>xd` buffer diagnostics
- `<leader>xq` quickfix (Trouble), `<leader>xt` TODOs (Trouble)
- `<leader>mp` markdown preview
- `gcc` toggle comment, `gc` comment operator, `gbc` block comment

## Adding a New Plugin

Add an entry to `lua/plugins.lua`. For complex configs, create `lua/config/<plugin-name>.lua` and call `require('config.<plugin-name>')` from the spec's `config` function. Run `:Lazy sync` inside Neovim to install.

## Adding a New LSP Server

1. Add the server name to the `servers` list in `lua/mason-lsp-conf.lua`
2. Add formatter/linter entries in `lua/config/conform.lua` and `lua/config/linter-conf.lua` as needed
3. Run `:MasonUpdate` inside Neovim to install tools

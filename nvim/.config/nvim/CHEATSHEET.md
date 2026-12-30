# Neovim Cheatsheet

Leader key = `Space`

---

## Navigation

### Within a Line
| Key | Action |
|-----|--------|
| `0` | Start of line |
| `^` | First non-blank character |
| `$` | End of line |
| `w` | Next word start (punctuation counts) |
| `W` | Next WORD start (space-separated only) |
| `b` | Previous word start |
| `B` | Previous WORD start |
| `e` | End of current word |
| `ge` | End of previous word |

`w` vs `W`: on `hello_world(` → `w` stops at `_` and `(`, `W` jumps the whole thing.

### Vertical Movement
| Key | Action |
|-----|--------|
| `15j` / `15k` | 15 lines down/up |
| `Ctrl-d` | Half page down (auto-centered) |
| `Ctrl-u` | Half page up (auto-centered) |
| `Ctrl-f` | Full page down |
| `Ctrl-b` | Full page up |
| `H` | Top of screen |
| `M` | Middle of screen |
| `L` | Bottom of screen |
| `{` / `}` | Jump between blank-line-separated paragraphs |
| `%` | Jump to matching bracket |

### Find Character (`f` / `t`) — Enhanced by Flash
| Key | Action |
|-----|--------|
| `f{char}` | Find next `{char}` (forward) — Flash highlights matches, pick with label |
| `F{char}` | Find **previous** `{char}` (backward) |
| `t{char}` | Jump to just **before** the next `{char}` (forward) |
| `T{char}` | Jump to just **after** the previous `{char}` (backward) |
| `;` | Repeat the last `f`/`F`/`t`/`T` in the **same** direction |
| `,` | Repeat the last `f`/`F`/`t`/`T` in the **opposite** direction |

Lowercase = forward, **uppercase = backward** (`f`→`F`, `t`→`T`). Flash enhances
all four to highlight labeled matches you can jump to. `;` keeps going the way
you were heading; `,` reverses.

These work as motions with operators: `df)` deletes up to and including the next
`)`, `ct"` changes up to (but not including) the next `"`, `dFx` deletes back to
the previous `x`.

#### `f`/`t` vs `s` — rule of thumb

**`s` is for moving, `f`/`t` is for editing.**

| Situation | Use |
|-----------|-----|
| Editing nearby on the current line | `f`/`t` + operator — `dt)`, `ct"`, `yf;` |
| Going anywhere else on screen | `s` |
| Same char several times along the line | `f,` then `;` `;` |

Why `f`/`t` wins for nearby edits:
- **No label to read** — you know where you'll land before pressing, so you type blind.
- **Fewer keys** — `f(` is 2; `s` is 3–4.
- **`t` stops *before* the char** — `dt)` keeps the `)`; `s` can only land *on* a match.
- **`.` repeats it** — `ct,` → type → `.` redoes it at the next comma.

On `let x = foo(bar, baz);`: `f(` → on `(`, `t(` → on the `o` before it.

### Flash (Jump Anywhere in 2 Keystrokes)
| Key | Action |
|-----|--------|
| `s` | Type 2 chars → jump to any match on screen |
| `S` | Flash treesitter — jump and select a syntax node |

This replaces mashing `hjkl`. Type `s` then the first 2 characters of your destination.

### Jumplist (Position History)
| Key | Action |
|-----|--------|
| `Ctrl-o` | Go to older position (works across files) |
| `Ctrl-i` | Go to newer position |

### Marks
| Key | Action |
|-----|--------|
| `ma` | Set mark `a` at cursor |
| `'a` | Jump to line of mark `a` |
| `` `a `` | Jump to exact position of mark `a` |

#### Special Marks (Auto-Set by Vim)
| Key | Where it jumps |
|-----|----------------|
| `''` | Line you were on before the last **jump** (e.g., before `gg`, `G`, `/search`, `gd`) |
| `'"` | Line where you **last exited** the current file (reopen a file → `'"` takes you back) |
| `'.` | Line of the **last change** you made |
| `'^` | Line where you last left **insert mode** |

#### Numbered Marks (Previous Sessions)
| Key | Where it jumps |
|-----|----------------|
| `'0` | Where you were when you **last exited Neovim** |
| `'1` | Where you were when you exited the time before that |
| `'2`–`'9` | Older exit positions (most recent first) |

These jump across files — `'0` is a quick way to get back to whatever you were working on last session. Neovim saves these in the shada file automatically.

`''` is the most useful day-to-day — it's a quick "go back to where I was" after any big jump. Pair with `Ctrl-o`/`Ctrl-i` for full jump history.

### Jumping Between Code Structures (Treesitter)
| Key | Action |
|-----|--------|
| `]m` / `[m` | Next / prev **function** start |
| `]M` / `[M` | Next / prev **function** end |
| `]]` / `[[` | Next / prev **class** start |
| `][` / `[]` | Next / prev **class** end |
| `]d` / `[d` | Next / prev **diagnostic** |
| `]h` / `[h` | Next / prev **git hunk** |
| `]t` / `[t` | Next / prev **TODO** comment |
| `]q` / `[q` | Next / prev **quickfix** item |

---

## LSP (Go-to / Hover / Rename)

These only work when an LSP server is attached (`:LspInfo` to check).

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gr` | Find all references (opens in Telescope, fires instantly) |
| `K` | Hover docs — press `K` **again** to jump into the popup and scroll |
| `<leader>k` | Signature help (normal mode) |
| `Ctrl-k` | Signature help (insert mode — while typing args) |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>f` | Format buffer (via conform.nvim) |
| `<leader>D` | Type definition |
| `[d` / `]d` | Previous / next diagnostic (Neovim built-in) |
| `<leader>e` | Open diagnostic float |
| `<leader>q` | Send diagnostics to location list |
| `<leader>ih` | Toggle **inlay hints** (inferred types / param names shown inline) |

Inlay hints are **on by default**. They render inferred types and parameter
names greyed-out inline — especially useful for learning Rust's type system.
Toggle them off with `<leader>ih` if they feel noisy.

---

## Telescope (Fuzzy Finder)

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files by name |
| `<leader>fa` | Find **all** files, including hidden and gitignored (`.env`, `build/`, ...) |
| `<leader>fg` | Live grep (search text across all files) |
| `<leader>fo` | **Recent files** — fastest way to reopen files you had open |
| `<leader>fb` | Switch between open buffers |
| `<leader>f.` | **Resume** last Telescope picker (re-use your last search) |
| `<leader>fr` | LSP references for symbol under cursor |
| `<leader>fs` | **Document symbols** (functions, vars in current file) |
| `<leader>fw` | **Workspace symbols** (across entire project) |
| `<leader>fd` | Browse all diagnostics |
| `<leader>ft` | Find **TODO**/FIXME/HACK comments |
| `<leader>fh` | Browse Neovim help |

Inside Telescope:

| Key | Action |
|-----|--------|
| `Ctrl-j` / `Ctrl-k` | Move down/up results |
| `Ctrl-n` / `Ctrl-p` | Also move down/up |
| `Enter` | Open file |
| `Ctrl-q` | **Send all results to quickfix** — then use `]q`/`[q` to iterate |
| `Ctrl-x` | Open in horizontal split |
| `Ctrl-v` | Open in vertical split |
| `Ctrl-t` | Open in new tab |
| `Ctrl-u` / `Ctrl-d` | Scroll preview up/down |
| `Esc` / `Ctrl-c` | Close |

---

## Buffers

**Buffer** = a file loaded in memory. Every file you open is a buffer. Bufferline makes them look like tabs at the top.

| Key | Action |
|-----|--------|
| `Shift-h` | Previous buffer |
| `Shift-l` | Next buffer |
| `<leader>bd` | Close current buffer |
| `<leader>bD` | **Force close** buffer (unsaved changes) |
| `<leader><leader>` | **Alternate buffer** — instantly swap to last file |

---

## File Explorer (nvim-tree)

| Key | Action |
|-----|--------|
| `Ctrl-n` | Toggle file explorer |
| `<leader>nf` | Reveal current file in explorer |

Inside the tree: `Enter` open, `a` new file, `d` delete, `r` rename, `?` show all keymaps.

---

## Git (gitsigns)

Gutter shows `│` on changed/added lines, `_` on deleted lines.

| Key | Action |
|-----|--------|
| `]h` | Next hunk |
| `[h` | Previous hunk |
| `<leader>hs` | Stage hunk under cursor |
| `<leader>hu` | Undo stage hunk |
| `<leader>hr` | Reset hunk to HEAD |
| `<leader>hS` | Stage entire buffer |
| `<leader>hp` | Preview hunk diff inline |
| `<leader>hb` | Blame current line (full) |
| `<leader>hd` | Diff this file against HEAD |
| `<leader>hs` (visual) | Stage only the **selected lines** (partial hunk) |
| `<leader>hr` (visual) | Reset only the **selected lines** |
| `ih` (text object) | The hunk under cursor — use as `vih`, `dih`, `cih` |

A **hunk** is a contiguous block of changes. You can stage individual hunks without staging the whole file. Use lazygit from i3 for full git TUI.

**Partial staging:** to stage just part of a hunk, visually select the lines
(`V` + motion) and press `<leader>hs`. The `ih` text object also works — `vih`
selects the whole hunk under the cursor.

---

## Diagnostics & Trouble

| Key | Action |
|-----|--------|
| `<leader>xx` | Toggle project-wide diagnostics |
| `<leader>xd` | Toggle diagnostics for current buffer only |
| `<leader>xq` | Toggle quickfix list |
| `<leader>xt` | Toggle **TODO comments** panel |

Inside Trouble: `j/k` to navigate, `Enter` to jump to location, `q` to close.

---

## Debugging (nvim-dap)

A real debugger: breakpoints, stepping, variable inspection. The UI panels
(variables, call stack, watches, REPL) open automatically when a session starts
and close when it ends. The `codelldb` adapter is installed via Mason on first
use (`:Mason` to check).

| Key | Action |
|-----|--------|
| `<leader>db` | Toggle breakpoint on current line |
| `<leader>dB` | Set **conditional** breakpoint (prompts for condition) |
| `<leader>dc` | **Continue** — starts the session the first time, then resumes |
| `<leader>di` | Step **into** a function |
| `<leader>do` | Step **over** (run the line, don't descend) |
| `<leader>dO` | Step **out** of the current function |
| `<leader>de` | **Evaluate** expression under cursor / selection |
| `<leader>dr` | Toggle the debug REPL |
| `<leader>du` | Toggle the DAP UI panels |
| `<leader>dl` | Re-run the **last** debug session |
| `<leader>dt` | **Terminate** the session |

**Typical flow:** put a breakpoint with `<leader>db` → `<leader>dc` to start →
step with `<leader>do`/`<leader>di` → hover a variable or `<leader>de` to
inspect → `<leader>dt` when done.

For **Rust**, don't launch via `<leader>dc` cold — use `:RustLsp debuggables`
(see below) so cargo builds the right target with debug symbols first.

---

## Rust (rustaceanvim)

rustaceanvim runs the **only** rust-analyzer (mason-lspconfig is told to skip
it). It adds Rust-specific actions on top of the normal LSP keys (`gd`, `K`,
`<leader>ca`, etc.). Clippy runs via rust-analyzer's check on save; inlay hints
are on by default. Hover (`K`) is empty until indexing finishes — watch Fidget.

| Key | Action |
|-----|--------|
| `<leader>rr` | **Runnables** — pick & run a `main`/test/example target |
| `<leader>rt` | **Testables** — run the test under the cursor (or pick one) |
| `<leader>rm` | Expand the **macro** under the cursor |
| `<leader>re` | **Explain** the error under the cursor (rustc `--explain`) |
| `<leader>rd` | **Render** the full cargo-style diagnostic (with arrows) |
| `<leader>ro` | Open **docs.rs** for the symbol under the cursor |
| `<leader>rc` | Open `Cargo.toml` |
| `<leader>rn` | Rename (generic LSP — listed here since it shares the prefix) |

Commands without a key (`:`):

| Command | Action |
|---------|--------|
| `:RustLsp debuggables` | Pick a target, build with debug symbols, **start the debugger** |
| `:RustLsp hover actions` | Hover with extra Rust actions |
| `:RustLsp parentModule` | Jump to the parent module |

Tip: `<leader>re` and `<leader>rd` are great while learning — they turn terse
inline errors into the full compiler explanation.

---

## Python

| Tool | Role |
|------|------|
| pyright | LSP (go-to, hover, types) |
| ruff | Format on save (`ruff format` + import sorting) and lint on open/save |

Ruff reads `[tool.ruff]` from `pyproject.toml` / `ruff.toml` if the project has one.

---

## TODO Comments

Highlights `TODO`, `FIXME`, `HACK`, `WARN`, `NOTE` in your code.

| Key | Action |
|-----|--------|
| `]t` / `[t` | Jump to next/prev TODO |
| `<leader>ft` | Find all TODOs in Telescope |
| `<leader>xt` | View all TODOs in Trouble panel |

---

## Treesitter Text Objects

Use with `v` (visual), `d` (delete), `c` (change), `y` (yank):

| Key | What it selects |
|-----|----------------|
| `af` / `if` | **Around/inside function** |
| `ac` / `ic` | **Around/inside class** |
| `aa` / `ia` | **Around/inside argument** |
| `a"` / `i"` | Around/inside double quotes |
| `a'` / `i'` | Around/inside single quotes |
| `a)` / `i)` | Around/inside parentheses |
| `a]` / `i]` | Around/inside brackets |
| `a}` / `i}` | Around/inside braces |
| `at` / `it` | Around/inside HTML tags |

Examples:
- `daf` — delete entire function
- `cic` — change inside class body
- `via` — visually select an argument
- `yif` — yank function body
- `gcaf` — comment out an entire function

### Argument Swapping
| Key | Action |
|-----|--------|
| `<leader>a` | Swap argument with **next** |
| `<leader>A` | Swap argument with **previous** |

---

## Change / Replace

### Single Character
| Key | Action |
|-----|--------|
| `r` + char | Replace character under cursor, stay in normal mode |
| `5ra` | Replace 5 characters with `a` |
| `R` | Enter overwrite mode (type to overwrite, `Esc` to exit) |

### Words
| Key | Action |
|-----|--------|
| `ciw` | Change inner word (whole word, regardless of cursor position) |
| `caw` | Change around word (word + trailing space) |
| `cw` | Change from cursor to end of word |
| `cc` | Change entire line |
| `C` | Change from cursor to end of line |
| `c0` | Change from cursor to start of line |

### Inside / Around Delimiters
| Key | Action |
|-----|--------|
| `ci"` | Change inside double quotes |
| `ci(` | Change inside parentheses |
| `ci{` | Change inside braces |
| `ca"` | Change around quotes (including the quotes) |
| `di"` | Delete inside quotes |
| `vi{` | Visually select inside braces |

### Replace Word Under Cursor Across File
```
:%s/\<word\>/replacement/g
```
Faster: `:%s/\<<Ctrl-r><Ctrl-w>\>/replacement/g` — `Ctrl-r Ctrl-w` pastes the word under cursor.

---

## Surround (nvim-surround)

| Key | Action |
|-----|--------|
| `ysiw"` | Surround word with `"` |
| `ysiw(` | Surround word with `( )` |
| `ys$"` | Surround to end of line with `"` |
| `cs"'` | Change surrounding `"` to `'` |
| `cs({` | Change surrounding `(` to `{` |
| `ds"` | Delete surrounding `"` |
| `ds(` | Delete surrounding `(` |

### Visual Mode Surround
1. Select text with `v` (or `V` for whole lines)
2. Press `S` then the desired character (`"`, `'`, `(`, `{`, etc.)

Example — wrap `hello world` in double quotes:
`viw` (select word) → `S"` → result: `"hello"`
`v$` (select to end of line) → `S"` → result: wraps selection in `"`

---

## Comments (Comment.nvim)

| Key | Action |
|-----|--------|
| `gcc` | Toggle comment on current line |
| `5gcc` | Toggle comment on 5 lines |
| `gc` | Toggle comment on visual selection |
| `gc{motion}` | Toggle comment over motion (e.g., `gcaf` = comment a function) |
| `gbc` | Toggle block comment on current line |
| `gb` | Toggle block comment on visual selection |
| `gco` | Add a comment line **below** and enter insert mode |
| `gcO` | Add a comment line **above** and enter insert mode |
| `gcA` | Add a comment at the **end** of the current line and enter insert mode |

Auto-detects language: `//` for Go/JS, `--` for Lua, `#` for Python.

`gco`/`gcO`/`gcA` are quick ways to start writing a comment without manually
opening a line and typing the comment leader.

---

## Joining Lines

| Key | Action |
|-----|--------|
| `J` | Join line below with a space (cursor stays in place) |
| `gJ` | Join line below with no space |
| `5J` | Join next 4 lines into current |
| `vipJ` | Select paragraph, join all lines |

---

## Indenting

| Key | Action |
|-----|--------|
| `>>` | Indent line right |
| `<<` | Indent line left |
| `>` (visual) | Indent selection right (stays selected) |
| `<` (visual) | Indent selection left (stays selected) |
| `=G` | Auto-indent from cursor to end of file |
| `gg=G` | Auto-indent entire file |

---

## Useful Miscellaneous

| Key | Action |
|-----|--------|
| `*` | Search for word under cursor (forward) |
| `#` | Search for word under cursor (backward) |
| `n` / `N` | Next / previous search match (auto-centered) |
| `Esc` | Clear search highlight |
| `Ctrl-s` | Save file |
| `Ctrl-Alt-j/k` | Move line (or selection) down/up |
| `p` (visual) | Paste without overwriting your clipboard |
| `gx` | Open the URL / file path under the cursor in your browser / default app |
| `Ctrl-l` | **Fast-wrap** (autopairs) — wrap the next item in `()`/`[]`/`{}`/quotes (insert mode) |

**`Ctrl-l` (fast_wrap):** in insert mode, with the cursor before some text,
press `Ctrl-l` then a bracket/quote char — it surrounds the item to the right.
Handy for wrapping an existing expression in parens or quotes as you type.
(Not the autopairs default `Alt-e`: i3 used to grab Alt+e, and now that i3 is on Super, WezTerm's tab navigator grabs it instead.)

---

## Filtering Buffer Through External Commands

Pipe buffer text through any shell command and replace it with the output. Powerful for reformatting, sorting, JSON pretty-printing, etc.

### Syntax

```
:{range}!{command}
```

| Part | Meaning |
|------|---------|
| `:` | Enter command mode |
| `{range}` | Lines to filter (`%` = whole file, `'<,'>` = visual selection, `5,10` = lines 5-10) |
| `!` | Pipe/filter — send the text through an external command |
| `{command}` | The shell command to run |

### JSON (jq)

| Command | Action |
|---------|--------|
| `:%!jq .` | Pretty-print entire buffer as JSON (`.` = the whole object) |
| `:%!jq -c .` | Compact (one-line) JSON |
| `:%!jq 'keys'` | Replace buffer with the top-level keys |
| `:%!jq '.items[]'` | Extract each element of `.items` |
| `:'<,'>!jq .` | Pretty-print just the visual selection |

### Other Useful Filters

| Command | Action |
|---------|--------|
| `:%!sort` | Sort all lines |
| `:%!sort -u` | Sort and remove duplicates |
| `:'<,'>!sort` | Sort the visual selection |
| `:%!uniq` | Remove adjacent duplicate lines |
| `:%!column -t` | Align columns by whitespace |
| `:%!python -m json.tool` | Pretty-print JSON without `jq` |
| `:%!xmllint --format -` | Pretty-print XML |
| `:%!yq .` | Pretty-print YAML (yq) |
| `:%!base64` | Base64-encode buffer |
| `:%!base64 -d` | Base64-decode buffer |
| `:%!tac` | Reverse line order |
| `:%!awk '{print NR, $0}'` | Number every line |

### Reading Command Output Into Buffer

| Command | Action |
|---------|--------|
| `:r !date` | Insert `date` output below cursor |
| `:r !curl -s url` | Insert HTTP response |
| `:0r !cat header.txt` | Insert file at top of buffer |

Tip: pair with `u` to undo if a filter mangles the buffer.

---

## Window Management

| Key | Action |
|-----|--------|
| `Ctrl-h/j/k/l` | Move between windows |
| `Ctrl-Up/Down` | Resize window height |
| `Ctrl-Left/Right` | Resize window width |
| `:split` / `:vsplit` | Horizontal / vertical split |
| `:q` | Close window |

---

## Terminal

Terminals are managed via i3 (`Super+Enter`, etc.). If you open one inside Neovim:

| Key | Action |
|-----|--------|
| `Esc Esc` | Exit terminal mode back to normal mode |

---

## Completion (nvim-cmp)

| Key | Action |
|-----|--------|
| `Tab` | Next completion item / expand snippet / jump snippet node |
| `Shift-Tab` | Previous completion item |
| `Ctrl-j/k` | Select item down/up |
| `Ctrl-Space` | Trigger completion manually |
| `Enter` | Confirm selection |
| `Ctrl-e` | Abort completion |
| `Ctrl-b/f` | Scroll docs up/down |

---

## Quickfix Workflow

The quickfix list is a project-wide list of locations. Powerful for search-and-replace across files.

1. `<leader>fg` — grep for something in Telescope
2. `Ctrl-q` — send all matches to quickfix
3. `]q` / `[q` — jump through each match
4. Make your edit, then `]q` to next

Also works with `gr` (references) → `Ctrl-q` → iterate.

---

## Multi-Line Editing

### Append / Prepend to Multiple Lines

**Visual Line + normal command** — the cleanest approach:

1. Select lines with `V` (+ motion)
2. Run a normal-mode command on every selected line:

| Command | Action |
|---------|--------|
| `:'<,'>normal A;` | Append `;` to end of each line |
| `:'<,'>normal Atext` | Append `text` to end of each line |
| `:'<,'>normal I// ` | Prepend `// ` to start of each line |

`A` = append at end, `I` = insert at start. Works with any normal-mode sequence.

### Visual Block Mode (Column Editing)

| Key | Action |
|-----|--------|
| `Ctrl-v` | Enter visual block mode (column select) |
| `Ctrl-v` → select → `I` → type → `Esc` | **Insert** text at start of each selected line |
| `Ctrl-v` → select → `A` → type → `Esc` | **Append** text at end of each selected line |
| `Ctrl-v` → select → `c` → type → `Esc` | **Replace** selected block with text |
| `Ctrl-v` → select → `d` | **Delete** selected column |
| `Ctrl-v` → select → `r` + char | **Replace** every selected character |

Example — add `const ` before lines 5-10:
1. `5G` → go to line 5
2. `Ctrl-v` → `5j` → select 6 lines in block mode
3. `I` → type `const ` → `Esc` → applied to all lines

### Run Any Normal Command on a Range

```
:'<,'>normal @q       " Run macro q on each selected line
:'<,'>normal .        " Repeat last change on each selected line
:10,20normal A,       " Append comma to lines 10-20
:%normal A;           " Append ; to every line in file
```

---

## Speed Tips

1. **`s` is your best friend** — Flash jump gets you anywhere in 2-3 keystrokes. Stop using `hjkl` to travel more than 2-3 lines.
2. **`<leader>fo` over `<leader>ff`** — Recent files is faster than searching when you're bouncing between files you already opened.
3. **`<leader><leader>` for ping-pong** — Instantly swap between two files (e.g., test and implementation).
4. **`<leader>f.` to resume** — Ran a grep, picked a result, want to go back to the same search? Resume instead of re-typing.
5. **Think in text objects** — `daf` (delete a function), `cia` (change inside argument), `yac` (yank a class). Compose verbs + objects.
6. **`<leader>a` to reorder args** — Faster than cut-paste when refactoring function signatures.
7. **`]m` / `[m` to skim** — Jump function-to-function to quickly understand a file's structure.
8. **`gr` → `Ctrl-q` → `]q`** — View all references, send to quickfix, iterate through them one by one.
9. **`<leader>fg` → `Ctrl-q` → `]q`** — Same pattern for project-wide grep-and-edit.
10. **`S` for structural selection** — Flash treesitter select lets you visually select syntax nodes (if/for/function blocks) instantly.

---

## Status Bar (lualine)

Shows: mode | git branch | diff stats | diagnostics count | filename | filetype | LSP status | cursor position. No interaction needed.

## Which-key

Press `<leader>` and pause ~1 second — a popup shows every available keybinding grouped by prefix. Useful when you forget a shortcut.

## Fidget

Small spinner in bottom-right while LSP is indexing. Tells you LSP is still loading.

## Indent Guides (indent-blankline)

Draws vertical lines at each indentation level. No interaction needed.

## Markdown Preview

| Key | Action |
|-----|--------|
| `<leader>mp` | Toggle markdown preview in browser |

---

## Which Movement Tool Should I Use?

There are a lot of ways to move. Don't agonize — pick by **how far** the target
is and **whether you can see it**. This is the decision order to internalize:

### The decision tree

```
Is the target ON SCREEN?
├── YES → can I see distinct 2 chars near it?
│        ├── YES → `s` + those 2 chars      (Flash — the default. Use this most.)
│        └── It's a whole if/for/fn block?  → `S`  (Flash treesitter select)
│
└── NO (off screen / don't know where) →
         ├── I know some text in it     → `/text`   (then `n`/`N`)
         ├── It's the word under cursor → `*`        (jumps to next occurrence)
         ├── It's a function/class      → `]m` / `[m`  (skim structure)
         ├── It's a definition          → `gd`        (LSP jump)
         └── It's a file                → `<leader>ff` / `<leader>fo` / `<leader><leader>`
```

### By distance — the short version

| Distance | Use | Not |
|----------|-----|-----|
| 1–3 chars on the line | `f`/`F` + char, then `;`/`,` | don't `s` for this |
| A word or two | `w` `b` `e` | |
| Anywhere on screen | **`s` + 2 chars** | stop spamming `hjkl` |
| A syntax block on screen | `S` | |
| Function to function | `]m` / `[m` | |
| Far in this file (visible number) | `{count}j` / `{count}k` | (relative numbers are on) |
| Off screen, known text | `/` then `n` | |
| To a symbol's definition | `gd` | |
| Another file | `<leader>ff` / `<leader>fo` | |
| **Back** where I just was | `Ctrl-o`, then `''`, or `<leader><leader>` | |

### The 90% rule

In practice you'll do almost everything with **five** tools. Master these
before worrying about the rest:

1. **`s`** (Flash) — your default "go there" for anything you can see.
2. **`f`/`F` + char, `;`/`,`** — surgical hops within a line, forward/backward (and as operator motions: `df,` `ct)` `dFx`).
3. **`/` + `n`** — anything off screen you can name by its text.
4. **`gd` / `Ctrl-o`** — dive into a definition, then bounce back.
5. **`]m` / `[m`** — skim a file function-by-function.

Everything else (`H`/`M`/`L`, `%`, `{`/`}`, marks, `*`) is a nice-to-have you
can add once these are automatic. **When in doubt, press `s`.**

### Movement + operators (where the real speed is)

The point of motions is that they compose with `d`/`c`/`y`/`v`. The same key
that *moves* also *operates* on the span:

| You want to… | Press |
|--------------|-------|
| Delete to the next `)` | `df)` |
| Change up to (not incl.) `"` | `ct"` |
| Delete a whole function | `daf` |
| Change inside the argument | `cia` |
| Yank to a Flash target | `y` then `s` + 2 chars |
| Visually select to a Flash target | `v` then `s` + 2 chars |

So "movement" and "editing" aren't separate skills — learn the motion once and
it works for jumping *and* for `d`/`c`/`y`/`v`.

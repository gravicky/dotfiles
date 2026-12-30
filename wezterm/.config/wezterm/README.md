# WezTerm Keybindings

> i3 Fedora setup — Super is i3 $mod, Alt is used for WezTerm.
> CapsLock = Esc (tap) / Ctrl (hold).
> Leader key: `Ctrl+a`
> Forgot a key? `Ctrl+Shift+P` opens WezTerm's command palette, which lists every action with its shortcut.

---

## Panes

| Shortcut | Action |
|---|---|
| `Alt+\` | Split right (side-by-side) |
| `Alt+-` | Split below (top/bottom) |
| `Alt+h` | Focus pane left |
| `Alt+j` | Focus pane down |
| `Alt+k` | Focus pane up |
| `Alt+l` | Focus pane right |
| `Alt+w` | Close current pane |
| `Alt+z` | Zoom/unzoom pane (toggle fullscreen) |

## Tabs

| Shortcut | Action |
|---|---|
| `Alt+[` | Previous tab |
| `Alt+]` | Next tab |
| `Alt+{` | Move tab left |
| `Alt+}` | Move tab right |
| `Alt+1-8` | Jump to tab by number |
| `Ctrl+Alt+1-8` | Move tab to position |
| `Alt+t` | Toggle last active tab |
| `Alt+e` | Tab navigator (fuzzy list) |
| `Alt+Shift+W` | Close current tab |
| `Leader → r` | Rename current tab |

## Search & Scroll

| Shortcut | Action |
|---|---|
| `Alt+f` | Search (case insensitive) |
| `Alt+Shift+F` | Search (case sensitive) |
| `Alt+u` | Scroll up half page |
| `Alt+d` | Scroll down half page |
| `Alt+x` | Enter copy mode (vim-style selection) |

### Copy Mode Keys (once inside copy mode)

| Key | Action |
|---|---|
| `h/j/k/l` | Move cursor left/down/up/right |
| `w/b` | Jump word forward/backward |
| `0/$` | Start/end of line |
| `g/G` | Top/bottom of scrollback |
| `Ctrl+u/d` | Half-page up/down |
| `v` | Start selection |
| `V` | Line selection |
| `/` | Search forward |
| `?` | Search backward |
| `y` | Copy selection and exit |
| `Esc/q` | Exit copy mode |

## Workspaces (Leader prefix)

> Press `Ctrl+a`, release, then press the key.

| Shortcut | Action |
|---|---|
| `Leader → f` | Workspace fuzzy finder |
| `Leader → h` | Previous workspace |
| `Leader → l` | Next workspace |
| `Leader → n` | Create new workspace (prompts for name) |
| `Leader → m` | Monitoring workspace (glances) |
| `Leader → d` | Debug overlay |

## Built-in Defaults (not overridden)

| Shortcut | Action |
|---|---|
| `Ctrl+Shift+T` | New tab |
| `Ctrl+Shift+N` | New window |
| `Ctrl+d` | Close pane (shell EOF) |
| `Ctrl+Tab` | Next tab |
| `Ctrl+Shift+Tab` | Previous tab |
| `Ctrl++` | Increase font size |
| `Ctrl+-` | Decrease font size |
| `Ctrl+0` | Reset font size |

---

## Terminal Movement Cheatsheet (Shell / Readline)

These work in zsh/bash and most terminal programs. With CapsLock mapped to Ctrl, these are all home-row accessible.

> **WezTerm conflict legend:** Shortcuts marked with :x: are grabbed by WezTerm (its pane/tab keys live on Alt) and won't reach the shell. Alternatives are provided.

### Cursor Movement

| Shortcut | Action | WezTerm conflict? |
|---|---|---|
| `Ctrl+f` | Move forward one character | |
| `Ctrl+b` | Move backward one character | |
| `Ctrl+Right` | Move forward one word (arrow alternative) | |
| `Ctrl+Left` | Move backward one word (arrow alternative) | |
| `Alt+b` | Move backward one word | |
| `Alt+f` | Move forward one word | :x: WezTerm search — use `Ctrl+Right` instead |
| `Ctrl+a` | Jump to beginning of line | |
| `Ctrl+e` | Jump to end of line | |
| `Home` | Jump to beginning of line (alternative to Ctrl+a) | |
| `End` | Jump to end of line | |

> Note: `Ctrl+a` is also your WezTerm leader key. WezTerm captures it first; press `Ctrl+a` twice (`Ctrl+a, Ctrl+a`) to send a literal `Ctrl+a` to the shell, or just use `Home`.

### Deleting Text

| Shortcut | Action | WezTerm conflict? |
|---|---|---|
| `Ctrl+d` | Delete character under cursor (or EOF if line empty) | |
| `Ctrl+h` | Delete character before cursor (backspace) | |
| `Ctrl+w` | Delete word backward (to previous whitespace) | |
| `Alt+Backspace` | Delete word backward (alternative to Ctrl+w) | |
| `Alt+d` | Delete word forward | :x: WezTerm scroll down — use `Ctrl+k`, or rebind in zsh (see below) |
| `Ctrl+u` | Delete from cursor to beginning of line | |
| `Ctrl+k` | Delete from cursor to end of line | |

> **Tip:** Since `Alt+d` (delete word forward) is taken by WezTerm, you can add this to your `.zshrc` to bind it to something else:
> ```zsh
> bindkey '^[D' kill-word  # Ctrl+Shift+d — delete word forward (if your terminal sends this)
> # or use Ctrl+k to kill to end of line, which covers most use cases
> ```

### History

| Shortcut | Action | WezTerm conflict? |
|---|---|---|
| `Ctrl+r` | Reverse search through history | |
| `Ctrl+s` | Forward search through history | |
| `Ctrl+p` / `Up` | Previous command | |
| `Ctrl+n` / `Down` | Next command | |
| `Alt+.` | Insert last argument of previous command | |
| `!!` | Repeat last command (in the command itself) | |
| `!$` | Last argument of previous command | |
| `!:n` | Nth argument of previous command (0-indexed) | |

### Other Useful

| Shortcut | Action | WezTerm conflict? |
|---|---|---|
| `Ctrl+l` | Clear screen | |
| `Ctrl+c` | Cancel/kill current command | |
| `Ctrl+z` | Suspend current process (resume with `fg`) | |
| `Ctrl+t` | Transpose (swap) two characters | |
| `Alt+t` | Transpose (swap) two words | :x: WezTerm last tab |
| `Alt+u` | Uppercase word from cursor | :x: WezTerm scroll up |
| `Alt+l` | Lowercase word from cursor | :x: WezTerm pane right |
| `Alt+c` | Capitalize word from cursor | |
| `Ctrl+_` | Undo last edit | |
| `Ctrl+y` | Yank (paste) last killed text | |
| `Alt+y` | Cycle through kill ring (after Ctrl+y) | |
| `Tab` | Autocomplete | |
| `Alt+?` | Show possible completions | |

### Zsh-Specific Extras

| Shortcut | Action | WezTerm conflict? |
|---|---|---|
| `Ctrl+x, Ctrl+e` | Open current command in $EDITOR | |
| `Alt+h` | Show man page for current command | :x: WezTerm pane left |
| `Alt+q` | Push current line to stack, restore after next command | |

### WezTerm Conflict Summary

These `Alt+key` combos are grabbed by WezTerm and **will not** reach the shell/Neovim:

| Grabbed by WezTerm | WezTerm action | Shell alternative |
|---|---|---|
| `Alt+f` | Search | `Ctrl+Right` (forward word) |
| `Alt+d` | Scroll down half page | `Ctrl+k` (kill to end of line) |
| `Alt+u` | Scroll up half page | — |
| `Alt+t` | Toggle last tab | — |
| `Alt+h/j/k/l` | Focus pane | — (`Alt+h` run-help, `Alt+l` lowercase lost) |
| `Alt+w` / `Alt+x` / `Alt+e` / `Alt+z` | Close pane / copy mode / tab navigator / zoom | — |
| `Alt+[` / `Alt+]` / `Alt+\` / `Alt+-` | Tabs / splits | — |
| `Alt+1-8` | Jump to tab | — (zsh digit-argument) |

Still free: `Alt+b`, `Alt+c` (fzf cd), `Alt+.`, `Alt+q`, `Alt+y`, `Alt+Backspace`.
Neovim: no `<M-…>` mappings are used, so nothing in nvim is lost (autopairs fast-wrap lives on `Ctrl-l`).

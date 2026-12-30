local wezterm = require("wezterm")     -- Pull in the wezterm API
local powerline = require("powerline") -- Load the functions from the powerline.lua file

-- This will hold the configuration.
local config = wezterm.config_builder()
local mux = wezterm.mux

-- Force zsh as login shell
config.default_prog = { '/usr/bin/zsh', '-l' }

-- This is where you actually apply your config choices

config.leader = { key = 'a', mods = 'CTRL' }

config.keys = {

    -- ----------------------------------- Search -----------------------------------
    -- (Ctrl+f freed — it's terminal forward-char)
    { key = 'f', mods = 'ALT',       action = wezterm.action.Search { CaseInSensitiveString = '' } },
    { key = 'F', mods = 'ALT|SHIFT', action = wezterm.action.Search { CaseSensitiveString = '' } },

    -- ----------------------------------- Panes -----------------------------------
    -- Split: \ = side-by-side, - = top/bottom (visual mnemonics)
    { key = '\\', mods = 'ALT',       action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' } },
    { key = '-',  mods = 'ALT',       action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' } },

    -- Navigate panes (vim hjkl, on ALT to avoid Neovim conflicts)
    { key = 'h', mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Left' },
    { key = 'j', mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Down' },
    { key = 'k', mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Up' },
    { key = 'l', mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Right' },

    -- Close pane / tab (Ctrl+w freed — it's terminal backward-kill-word)
    { key = 'w', mods = 'ALT',       action = wezterm.action.CloseCurrentPane { confirm = false } },
    { key = 'W', mods = 'ALT|SHIFT', action = wezterm.action.CloseCurrentTab { confirm = false } },

    -- Zoom pane (toggle fullscreen for current pane)
    { key = 'z', mods = 'ALT', action = wezterm.action.TogglePaneZoomState },

    -- ----------------------------------- Tabs -----------------------------------
    -- Navigate tabs
    { key = '[', mods = 'ALT', action = wezterm.action.ActivateTabRelative(-1) },
    { key = ']', mods = 'ALT', action = wezterm.action.ActivateTabRelative(1) },

    -- Move tabs
    { key = '{', mods = 'ALT|SHIFT', action = wezterm.action.MoveTabRelative(-1) },
    { key = '}', mods = 'ALT|SHIFT', action = wezterm.action.MoveTabRelative(1) },

    -- Toggle last tab (Ctrl+t freed — it's terminal transpose-chars)
    { key = 't', mods = 'ALT', action = wezterm.action.ActivateLastTab },

    -- Tab navigator (fuzzy list of all tabs)
    { key = 'e', mods = 'ALT', action = wezterm.action.ShowTabNavigator },

    -- Rename current tab
    {
        key = 'r',
        mods = 'LEADER',
        action = wezterm.action.PromptInputLine {
            description = wezterm.format {
                { Attribute = { Intensity = 'Bold' } },
                { Foreground = { AnsiColor = 'Fuchsia' } },
                { Text = 'Rename tab:' },
            },
            action = wezterm.action_callback(function(window, pane, line)
                if line then
                    window:active_tab():set_title(line)
                end
            end),
        },
    },

    -- ----------------------------------- Copy Mode & Scroll -----------------------------------
    -- Copy mode (vim-like visual selection in scrollback)
    { key = 'x', mods = 'ALT', action = wezterm.action.ActivateCopyMode },

    -- Scroll half-page (like Ctrl+u/d in Vim)
    { key = 'u', mods = 'ALT', action = wezterm.action.ScrollByPage(-0.5) },
    { key = 'd', mods = 'ALT', action = wezterm.action.ScrollByPage(0.5) },

    -- ----------------------------------- Debug -----------------------------------
    { key = 'd', mods = 'LEADER', action = wezterm.action.ShowDebugOverlay },

    -- ----------------------------------- Workspaces -----------------------------------
    -- Fuzzy finder for workspaces
    { key = 'f', mods = 'LEADER', action = wezterm.action.ShowLauncherArgs { flags = 'FUZZY|WORKSPACES' } },

    -- Navigate workspaces
    { key = 'l', mods = 'LEADER', action = wezterm.action.SwitchWorkspaceRelative(1) },
    { key = 'h', mods = 'LEADER', action = wezterm.action.SwitchWorkspaceRelative(-1) },

    -- Switch to monitoring workspace
    {
        key = 'm',
        mods = 'LEADER',
        action = wezterm.action.SwitchToWorkspace {
            name = 'monitoring',
            spawn = {
                args = { '/usr/bin/glances' },
            },
        },
    },

    -- Create new workspace
    {
        key = 'n',
        mods = 'LEADER',
        action = wezterm.action.PromptInputLine {
            description = wezterm.format {
                { Attribute = { Intensity = 'Bold' } },
                { Foreground = { AnsiColor = 'Fuchsia' } },
                { Text = 'Enter name for new workspace' },
            },
            action = wezterm.action_callback(function(window, pane, line)
                if line then
                    window:perform_action(
                        wezterm.action.SwitchToWorkspace {
                            name = line,
                        },
                        pane
                    )
                end
            end),
        },
    },

    -- To delete a workspace, close all tabs in that workspace

}

-- ALT + number to activate tab by position
for i = 1, 8 do
    table.insert(config.keys, { key = tostring(i), mods = 'ALT', action = wezterm.action.ActivateTab(i - 1) })
end

-- CTRL + ALT + number to move tab to position
for i = 1, 8 do
    table.insert(config.keys, { key = tostring(i), mods = 'CTRL|ALT', action = wezterm.action.MoveTab(i - 1) })
end

-- Bind the update-status handler from powerline.lua
wezterm.on('update-status', function(window, _)
    powerline.update_right_status(window)
end)

-- and finally, return the configuration to wezterm
return config

-- ============================================================================
-- KEYBINDING REFERENCE
-- ============================================================================
--
-- ALT (free since i3 uses Super as $mod)
-- ────────────────────────────────────────
-- Panes:
--   Alt+\         Split right (side-by-side)
--   Alt+-         Split below (top/bottom)
--   Alt+h/j/k/l  Navigate panes (vim-style)
--   Alt+w         Close pane
--   Alt+z         Zoom/unzoom pane
--
-- Tabs:
--   Alt+[/]       Previous/next tab
--   Alt+{/}       Move tab left/right
--   Alt+1-8       Jump to tab by number
--   Ctrl+Alt+1-8  Move tab to position
--   Alt+t         Toggle last tab
--   Alt+e         Tab navigator (fuzzy list)
--   Alt+Shift+W   Close tab
--
-- Search & Scroll:
--   Alt+f         Search (case insensitive)
--   Alt+Shift+F   Search (case sensitive)
--   Alt+u         Scroll up half page
--   Alt+d         Scroll down half page
--   Alt+x         Copy mode (vim-style selection)
--
-- LEADER (Ctrl+a, then key)
-- ────────────────────────────────────────
--   Leader+r        Rename tab
--   Leader+d        Debug overlay
--   Leader+f        Workspace fuzzy finder
--   Leader+h/l      Previous/next workspace
--   Leader+n        New workspace
--   Leader+m        Monitoring workspace (glances)
--
-- DEFAULTS (built-in, not overridden)
-- ────────────────────────────────────────
--   Ctrl+Shift+T    New tab
--   Ctrl+Shift+N    New window
--   Ctrl+d          Close pane (shell EOF)
--   Ctrl+Tab        Next tab (built-in)
--   Ctrl++/-        Increase/decrease font size

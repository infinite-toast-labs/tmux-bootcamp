# Lesson 06 — Customization

tmux is configured through `~/.tmux.conf`. Changes take effect when tmux reads the file — either on server start or when you reload it.

## The Config File

Create or edit `~/.tmux.conf`:

```bash
$ vim ~/.tmux.conf
```

After editing, reload without restarting tmux:

```
Prefix → :
source-file ~/.tmux.conf
```

Or from the shell:

```bash
$ tmux source-file ~/.tmux.conf
```

> **Why?** Reloading lets you iterate on your config without killing your sessions.

### Try It

1. Look at the `sample.tmux.conf` file included with this lesson.
2. Copy it to your home directory: `cp sample.tmux.conf ~/.tmux.conf`
3. Inside tmux, reload: `Prefix → :` then `source-file ~/.tmux.conf`

## Rebinding the Prefix Key

Many users rebind the prefix from `Ctrl-b` to `Ctrl-a` (easier to reach):

```tmux
# Change prefix to Ctrl-a
unbind C-b
set-option -g prefix C-a
bind-key C-a send-prefix
```

> **Why?** `Ctrl-b` requires stretching. `Ctrl-a` is right under your pinky. The `send-prefix` line lets you send a literal `Ctrl-a` to programs by pressing it twice.

## Enabling Mouse Support

```tmux
set -g mouse on
```

With mouse mode enabled you can:

- Click to select panes
- Drag pane borders to resize
- Scroll with the scroll wheel (enters copy mode)
- Click window names in the status bar

### Try It

1. Add `set -g mouse on` to your `.tmux.conf`.
2. Reload the config.
3. Try clicking between panes and scrolling.

## Easier Splits

The default split keys (`%` and `"`) are hard to remember. Many people rebind them:

```tmux
# Split with | and -
bind-key | split-window -h -c "#{pane_current_path}"
bind-key - split-window -v -c "#{pane_current_path}"
```

The `-c "#{pane_current_path}"` part opens the new pane in the same directory.

## Pane Navigation with Alt-Arrow

Skip the prefix for pane navigation:

```tmux
# Switch panes with Alt-arrow (no prefix needed)
bind-key -n M-Left select-pane -L
bind-key -n M-Right select-pane -R
bind-key -n M-Up select-pane -U
bind-key -n M-Down select-pane -D
```

The `-n` flag means "no prefix required."

## Status Bar Customization

```tmux
# Status bar colors
set -g status-style 'bg=#333333 fg=#ffffff'

# Status bar content
set -g status-left '[#S] '
set -g status-right '%H:%M %d-%b-%y'
set -g status-left-length 20

# Window status
set -g window-status-current-style 'fg=#ffffff bg=#555555 bold'
```

### Status Bar Variables

| Variable | Meaning |
|----------|---------|
| `#S` | Session name |
| `#W` | Window name |
| `#I` | Window index |
| `#P` | Pane index |
| `#H` | Hostname |
| `#T` | Pane title |

## Appearance

```tmux
# Start window numbering at 1 (easier to reach on keyboard)
set -g base-index 1
setw -g pane-base-index 1

# Renumber windows when one is closed
set -g renumber-windows on

# Increase scrollback buffer
set -g history-limit 10000

# Reduce escape delay (important for vim users)
set -sg escape-time 10

# Enable 256 colors
set -g default-terminal "screen-256color"
```

## Vi Mode in Copy Mode

```tmux
# Use vi keys in copy mode
setw -g mode-keys vi

# Vi-style copy bindings
bind-key -T copy-mode-vi v send-keys -X begin-selection
bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel
```

## Quick Config Reload Binding

```tmux
# Reload config with Prefix → r
bind-key r source-file ~/.tmux.conf \; display-message "Config reloaded!"
```

### Try It

1. Add this reload binding to your `.tmux.conf`.
2. Reload one last time with `Prefix → :` then `source-file ~/.tmux.conf`.
3. Now you can just press `Prefix → r` to reload.

## Summary

| What | How |
|------|-----|
| Config file | `~/.tmux.conf` |
| Reload config | `Prefix → :` then `source-file ~/.tmux.conf` |
| Change prefix | `set-option -g prefix C-a` |
| Enable mouse | `set -g mouse on` |
| Bind a key | `bind-key X command` |
| Bind without prefix | `bind-key -n Key command` |

A complete starter config is included in this lesson: [`sample.tmux.conf`](sample.tmux.conf).

## Next

[Lesson 07 — Scripting →](../07-scripting/playbook.md)

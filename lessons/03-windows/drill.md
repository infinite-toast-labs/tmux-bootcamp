# Lesson 03 — Windows

Windows are like tabs inside a tmux session. Each window holds one or more panes and occupies the full terminal screen.

> **Why?** Use panes for things you want to see at the same time (code + tests). Use windows for things you want to switch between (editor, server, database).

## Creating Windows

```
Prefix → c
```

A new window appears with a fresh shell. The status bar shows all windows:

```
[work] 0:editor* 1:server- 2:bash
```

- `*` marks the current window
- `-` marks the previous window

### Try It

1. Start a session: `tmux new-session -s windows` (or run `./sandbox.sh`).
2. Press `Prefix → c` twice to create two more windows.
3. Check the status bar — you should see three windows.

## Switching Windows

| Keys | Action |
|------|--------|
| `Prefix → n` | Next window |
| `Prefix → p` | Previous window |
| `Prefix → 0-9` | Jump to window by number |
| `Prefix → l` | Toggle to last window |
| `Prefix → w` | Interactive window list (use arrows + Enter) |

### Try It

1. Press `Prefix → 0` to go to the first window.
2. Press `Prefix → n` to move forward.
3. Press `Prefix → w` to see the interactive picker.

## Renaming Windows

```
Prefix → ,
```

Type the new name and press Enter.

> **Why?** Named windows make the status bar useful. Instead of `0:bash 1:bash 2:bash`, you get `0:editor 1:server 2:logs`.

### Try It

1. Press `Prefix → ,`, type `editor`, press Enter.
2. Move to the next window and rename it `server`.
3. Check the status bar — much clearer now!

## Reordering Windows

tmux doesn't have a single-key shortcut for reordering, but you can use the command prompt:

```
Prefix → :
swap-window -s 2 -t 0
```

This swaps window 2 with window 0.

To move the current window left or right:

```
Prefix → :
swap-window -t -1      # move left
swap-window -t +1      # move right
```

### Try It

1. With three windows, press `Prefix → :`.
2. Type `swap-window -t -1` and press Enter.
3. The current window moves one position left in the status bar.

## Closing Windows

| Method | How |
|--------|-----|
| `exit` in the last pane | Closes the window |
| `Prefix → &` | Kill the window (prompts for confirmation) |

### Try It

1. Create a spare window with `Prefix → c`.
2. Press `Prefix → &` and confirm with `y`.

## Finding Windows

When you have many windows:

```
Prefix → f
```

Type a search string to find a window by name or content.

## Automatic Renaming

By default, tmux auto-renames windows based on the running command. To prevent this:

```
Prefix → :
set-option -g allow-rename off
```

Or add it to your `.tmux.conf` (see [Lesson 06](../06-customization/playbook.md)).

## Summary

| Action | Keys |
|--------|------|
| New window | `Prefix → c` |
| Next / previous | `Prefix → n` / `Prefix → p` |
| Jump by number | `Prefix → 0-9` |
| Last window | `Prefix → l` |
| Window list | `Prefix → w` |
| Rename | `Prefix → ,` |
| Find | `Prefix → f` |
| Kill window | `Prefix → &` |
| Swap windows | `Prefix → :` then `swap-window -t ±N` |

## Next

[Lesson 04 — Sessions →](../04-sessions/playbook.md)

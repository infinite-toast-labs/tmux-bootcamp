# Lesson 02 — Panes

Panes split a single window into multiple terminal areas. This is tmux's killer feature for keeping related work visible at once.

## Splitting Panes

| Keys | Action |
|------|--------|
| `Prefix → %` | Split vertically (left/right) |
| `Prefix → "` | Split horizontally (top/bottom) |

> **Why?** Vertical split (`%`) gives you side-by-side terminals — great for code + output. Horizontal split (`"`) stacks terminals — great for a log tail below your editor.

### Try It

1. Start a session: `tmux new-session -s panes` (or run `./sandbox.sh`).
2. Press `Prefix → %` — you now have two panes side by side.
3. Press `Prefix → "` in the right pane — it splits top/bottom.
4. You should have three panes.

## Navigating Panes

| Keys | Action |
|------|--------|
| `Prefix → ←/→/↑/↓` | Move to the pane in that direction |
| `Prefix → o` | Cycle to the next pane |
| `Prefix → ;` | Toggle to the last active pane |
| `Prefix → q` | Flash pane numbers, then press a number to jump |

### Try It

1. Use `Prefix → ←` and `Prefix → →` to move between panes.
2. Try `Prefix → q` — numbers flash on each pane. Press one to jump there.

## Resizing Panes

Hold `Prefix` and press an arrow key repeatedly, or use the precise commands:

| Keys | Action |
|------|--------|
| `Prefix → Ctrl-←/→/↑/↓` | Resize by 1 cell |
| `Prefix → Alt-←/→/↑/↓` | Resize by 5 cells |

You can also resize from the command line:

```bash
# Inside tmux, press Prefix → : to open the command prompt, then:
resize-pane -D 10    # down 10 cells
resize-pane -R 20    # right 20 cells
```

### Try It

1. Navigate to a pane border.
2. Press `Prefix → Ctrl-→` several times to widen the current pane.
3. Press `Prefix → Alt-←` to shrink it quickly.

## Zooming a Pane

```
Prefix → z
```

This toggles a pane to fill the entire window. Press again to unzoom.

> **Why?** You often want to glance at a pane full-screen (e.g., reading a stack trace) then go back to your layout.

### Try It

1. With multiple panes open, press `Prefix → z` on one.
2. It fills the screen. Press `Prefix → z` again to restore the layout.

## Closing Panes

| Method | How |
|--------|-----|
| Type `exit` | Closes the shell and the pane |
| `Prefix → x` | Kill the current pane (prompts for confirmation) |

### Try It

1. Navigate to a pane and press `Prefix → x`.
2. Confirm with `y`. The pane closes and the remaining panes resize.

## Pane Layouts

tmux has built-in layouts you can cycle through:

```
Prefix → Space
```

Each press cycles: even-horizontal → even-vertical → main-horizontal → main-vertical → tiled.

### Try It

1. Create 3-4 panes.
2. Press `Prefix → Space` repeatedly to see each layout.

## Summary

| Action | Keys |
|--------|------|
| Split vertical | `Prefix → %` |
| Split horizontal | `Prefix → "` |
| Navigate | `Prefix → arrows` |
| Cycle panes | `Prefix → o` |
| Show pane numbers | `Prefix → q` |
| Resize (fine) | `Prefix → Ctrl-arrows` |
| Resize (coarse) | `Prefix → Alt-arrows` |
| Zoom toggle | `Prefix → z` |
| Kill pane | `Prefix → x` |
| Cycle layouts | `Prefix → Space` |

## Next

[Lesson 03 — Windows →](../03-windows/playbook.md)

# Lesson 05 — Copy Mode

Copy mode lets you scroll through terminal output, search for text, and copy/paste — all without a mouse.

> **Why?** Your terminal only shows what fits on screen. Copy mode gives you access to the scrollback buffer — all the output that has scrolled past. This is essential when reading long logs, stack traces, or command output.

## Entering Copy Mode

```
Prefix → [
```

The top-right corner shows the current position in the buffer (e.g., `[0/500]`).

To exit copy mode, press `q` or `Escape`.

### Try It

1. Start a session: `tmux new-session -s copymode` (or run `./sandbox.sh`).
2. Run a command that produces output: `seq 1 200`
3. Press `Prefix → [` to enter copy mode.
4. Press `q` to exit.

## Emacs vs Vi Mode

tmux copy mode defaults to **emacs** keybindings. You can switch to **vi** keybindings if you prefer:

```
Prefix → :
set-window-option -g mode-keys vi
```

Or permanently in `~/.tmux.conf` (see [Lesson 06](../06-customization/playbook.md)):

```tmux
setw -g mode-keys vi
```

> **Why?** This matters because the keys for selection, scrolling, and navigation are completely different between the two modes. This lesson documents **both** — emacs (default) first, vi alternative in parentheses.

Check which mode you're using:

```
Prefix → :
show-window-options -g mode-keys
```

## Scrolling

In copy mode:

| Action | Emacs (default) | Vi mode |
|--------|----------------|---------|
| Scroll one line | `↑ / ↓` | `↑ / ↓` or `j / k` |
| Scroll one page | `Page Up / Page Down` | `Page Up / Page Down` |
| Half page up | `Ctrl-b` | `Ctrl-u` |
| Half page down | `Ctrl-f` | `Ctrl-d` |
| Top of buffer | `Alt-<` | `g` |
| Bottom of buffer | `Alt->` | `G` |

### Try It

1. Enter copy mode (`Prefix → [`).
2. Scroll to the top: `Alt-<` (emacs) or `g` (vi).
3. Scroll back to the bottom: `Alt->` (emacs) or `G` (vi).
4. Use `Ctrl-b` / `Ctrl-f` (emacs) or `Ctrl-u` / `Ctrl-d` (vi) for half pages.

## Searching

In copy mode:

| Key | Action |
|-----|--------|
| Search forward | `Ctrl-s` | `/` |
| Search backward | `Ctrl-r` | `?` |
| Next match | `Ctrl-s` (again) | `n` |
| Previous match | `Ctrl-r` (again) | `N` |

### Try It

1. Run `./sandbox.sh` to fill the screen with text.
2. Enter copy mode (`Prefix → [`).
3. **Emacs:** Press `Ctrl-s`, type `ERROR`, press Enter. Press `Ctrl-s` again for next match.
4. **Vi:** Press `/`, type `ERROR`, press Enter. Press `n` / `N` to jump between matches.

## Copying Text

The copy workflow differs by mode:

**Emacs (default):**

1. Enter copy mode: `Prefix → [`
2. Navigate to the start of what you want to copy.
3. Press `Ctrl-Space` to start selection.
4. Move to the end of the selection.
5. Press `Alt-w` to copy the selection.

**Vi mode:**

1. Enter copy mode: `Prefix → [`
2. Navigate to the start of what you want to copy.
3. Press `Space` to start selection.
4. Move to the end of the selection.
5. Press `Enter` to copy (yank) the selection.

The text is now in tmux's paste buffer.

### Try It

1. Enter copy mode.
2. Navigate to a line of text.
3. **Emacs:** Press `Ctrl-Space`, move right, press `Alt-w`.
4. **Vi:** Press `Space`, move right, press `Enter`.

## Pasting

```
Prefix → ]
```

This pastes from tmux's paste buffer.

### Try It

1. After copying text (above), press `Prefix → ]` to paste it at your cursor.

## Rectangle (Block) Selection

You can select a rectangular block instead of full lines:

**Emacs:** Press `R` after starting a selection to toggle rectangle mode.

**Vi:** Press `v` after starting a selection to toggle rectangle mode.

1. Enter copy mode: `Prefix → [`
2. Move to the start position.
3. Start selection (`Ctrl-Space` / `Space`).
4. Toggle rectangle mode (`R` / `v`).
5. Move to the end position.
6. Copy (`Alt-w` / `Enter`).

## Buffer Management

tmux keeps a stack of paste buffers:

```bash
# List all buffers
Prefix → :
list-buffers

# Paste from a specific buffer
Prefix → :
paste-buffer -b 0

# Save buffer to a file
Prefix → :
save-buffer ~/tmux-buffer.txt
```

## Increasing Scrollback

By default tmux keeps 2000 lines of scrollback. To increase it:

```bash
# In tmux command prompt (Prefix → :)
set-option -g history-limit 10000
```

Or add to your `.tmux.conf` (see [Lesson 06](../06-customization/playbook.md)).

## Summary

| Action | Emacs (default) | Vi mode |
|--------|----------------|---------|
| Enter copy mode | `Prefix → [` | `Prefix → [` |
| Exit copy mode | `q` or `Escape` | `q` or `Escape` |
| Scroll up/down | `↑/↓`, `Ctrl-b/f` | `↑/↓`, `j/k`, `Ctrl-u/d` |
| Top / bottom | `Alt-<` / `Alt->` | `g` / `G` |
| Search forward | `Ctrl-s` | `/` |
| Search backward | `Ctrl-r` | `?` |
| Start selection | `Ctrl-Space` | `Space` |
| Copy | `Alt-w` | `Enter` |
| Paste | `Prefix → ]` | `Prefix → ]` |
| Rectangle select | `R` | `v` |

## Next

[Lesson 06 — Customization →](../06-customization/playbook.md)

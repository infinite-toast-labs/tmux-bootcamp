# tmux Cheat Sheet

> Default prefix: `Ctrl-b` (press and release before the command key)

## Sessions

| Action | Keys / Command |
|--------|---------------|
| New session | `tmux new-session -s NAME` |
| List sessions | `tmux ls` |
| Attach | `tmux a -t NAME` |
| Attach or create | `tmux new-session -A -s NAME` |
| Detach | `Prefix → d` |
| Rename session | `Prefix → $` |
| Session picker | `Prefix → s` |
| Next session | `Prefix → )` |
| Previous session | `Prefix → (` |
| Last session | `Prefix → L` |
| Kill session | `tmux kill-session -t NAME` |

## Windows

| Action | Keys |
|--------|------|
| New window | `Prefix → c` |
| Next window | `Prefix → n` |
| Previous window | `Prefix → p` |
| Window by number | `Prefix → 0-9` |
| Last window | `Prefix → l` |
| Window list | `Prefix → w` |
| Find window | `Prefix → f` |
| Rename window | `Prefix → ,` |
| Kill window | `Prefix → &` |
| Swap window | `:swap-window -t ±N` |

## Panes

| Action | Keys |
|--------|------|
| Split vertical (left/right) | `Prefix → %` |
| Split horizontal (top/bottom) | `Prefix → "` |
| Navigate panes | `Prefix → arrows` |
| Cycle panes | `Prefix → o` |
| Previous pane | `Prefix → ;` |
| Show pane numbers | `Prefix → q` |
| Zoom toggle | `Prefix → z` |
| Kill pane | `Prefix → x` |
| Resize (1 cell) | `Prefix → Ctrl-arrows` |
| Resize (5 cells) | `Prefix → Alt-arrows` |
| Cycle layouts | `Prefix → Space` |
| Break pane to window | `Prefix → !` |

## Copy Mode

> Default is **emacs** keys. Switch to vi with: `setw -g mode-keys vi`

| Action | Emacs (default) | Vi mode |
|--------|----------------|---------|
| Enter copy mode | `Prefix → [` | `Prefix → [` |
| Exit copy mode | `q` or `Escape` | `q` or `Escape` |
| Scroll up/down | `↑/↓` or `Ctrl-b/f` | `↑/↓`, `j/k`, `Ctrl-u/d` |
| Page up/down | `PgUp` / `PgDn` | `PgUp` / `PgDn` |
| Top of buffer | `Alt-<` | `g` |
| Bottom of buffer | `Alt->` | `G` |
| Search forward | `Ctrl-s` | `/` |
| Search backward | `Ctrl-r` | `?` |
| Next match | `Ctrl-s` (again) | `n` |
| Previous match | `Ctrl-r` (again) | `N` |
| Start selection | `Ctrl-Space` | `Space` |
| Copy selection | `Alt-w` | `Enter` |
| Paste | `Prefix → ]` |

## Command Line

| Action | Keys / Command |
|--------|---------------|
| Command prompt | `Prefix → :` |
| Reload config | `:source-file ~/.tmux.conf` |
| List keys | `:list-keys` |
| Show options | `:show-options -g` |
| Capture pane | `:capture-pane` |

## Useful Command-Line Flags

| Flag | Meaning |
|------|---------|
| `-d` | Detached (create in background) |
| `-s NAME` | Session name |
| `-n NAME` | Window name |
| `-t TARGET` | Target (session:window.pane) |
| `-c DIR` | Start in directory |
| `-S SOCKET` | Use a specific socket path |
| `-r` | Read-only attach |
| `-A` | Attach or create if not exists |

## Target Syntax

```
-t session:window.pane

Examples:
  -t work           → session "work"
  -t work:2         → window 2 in "work"
  -t work:2.1       → pane 1 of window 2 in "work"
  -t :2.1           → current session, window 2, pane 1
```

# tmux Bootcamp

A hands-on, progressive tutorial for mastering tmux — the terminal multiplexer.

## Prerequisites

- A Unix-like OS (Linux, macOS, WSL)
- tmux 3.0+ installed (`tmux -V` to check)
- A terminal emulator
- Basic comfort with the command line

### Installing tmux

```bash
# macOS
brew install tmux

# Debian / Ubuntu
sudo apt install tmux

# Fedora
sudo dnf install tmux

# Arch
sudo pacman -S tmux
```

## How to Use This Repo

Each lesson lives in `lessons/NN-topic/` and contains:

| File | Purpose |
|------|---------|
| `playbook.md` | Self-contained lesson (5-15 min read + exercises) |
| `sandbox.sh` | Optional script that sets up a practice environment |

**Recommended workflow:**

1. Open the playbook in one terminal (or your editor).
2. Run the sandbox script in another terminal to get a practice session.
3. Work through the **Try It** blocks hands-on.

## Lessons

| # | Topic | What You'll Learn |
|---|-------|-------------------|
| 01 | [First Session](lessons/01-first-session/playbook.md) | Start tmux, the prefix key, kill a session |
| 02 | [Panes](lessons/02-panes/playbook.md) | Split, navigate, resize, and close panes |
| 03 | [Windows](lessons/03-windows/playbook.md) | Create, rename, switch, and reorder windows |
| 04 | [Sessions](lessons/04-sessions/playbook.md) | Detach, attach, list, rename, switch sessions |
| 05 | [Copy Mode](lessons/05-copy-mode/playbook.md) | Scrollback, search, copy and paste |
| 06 | [Customization](lessons/06-customization/playbook.md) | .tmux.conf, rebind prefix, mouse, status bar |
| 07 | [Scripting](lessons/07-scripting/playbook.md) | Automate layouts, send keys, sessionizer |
| 08 | [Pair Programming](lessons/08-pair-programming/playbook.md) | Shared sessions, sockets, read-only attach |
| 09 | [Workflows](lessons/09-workflows/playbook.md) | Real-world dev, ops, and remote patterns |

## Quick Reference

See [reference/cheatsheet.md](reference/cheatsheet.md) for a keybinding cheat sheet.

## Conventions Used

- `Prefix` means press `Ctrl-b` (the default tmux prefix key), then release before pressing the next key.
- Key sequences are written as `Prefix → d` (press Ctrl-b, release, press d).
- Shell commands start with `$`.
- **Try It** blocks are hands-on exercises — do them!
- **Why?** callouts explain the mental model behind the feature.

## License

MIT

# Lesson 07 — Scripting tmux

tmux's CLI is fully scriptable. You can automate session creation, window layouts, and even send keystrokes to panes — all from a shell script.

> **Why?** Instead of manually setting up your workspace every morning (open tmux, split panes, start server, open editor, tail logs...), you write a script once and run it forever.

## Sending Keys

`tmux send-keys` types into a pane programmatically:

```bash
# Send a command to a specific pane
tmux send-keys -t mysession:0.0 "echo hello" C-m
```

- `-t mysession:0.0` targets session `mysession`, window `0`, pane `0`
- `C-m` is Enter (Ctrl-m)

### Target Syntax

```
-t session:window.pane
```

| Target | Meaning |
|--------|---------|
| `-t work` | Session named "work" (current window/pane) |
| `-t work:2` | Session "work", window 2 |
| `-t work:2.1` | Session "work", window 2, pane 1 |
| `-t :2.1` | Current session, window 2, pane 1 |

### Try It

1. Create a session: `tmux new-session -d -s test`
2. Send a command: `tmux send-keys -t test "echo 'Hello from a script!'" C-m`
3. Attach and verify: `tmux a -t test`

## Building a Layout Script

Here's the pattern for automating a workspace:

```bash
#!/usr/bin/env bash
set -euo pipefail

SESSION="myproject"

# Kill old session if it exists
tmux kill-session -t "$SESSION" 2>/dev/null || true

# Create session with first window
tmux new-session -d -s "$SESSION" -n editor

# Split the editor window
tmux split-window -h -t "$SESSION:editor"
tmux split-window -v -t "$SESSION:editor.1"

# Send commands to each pane
tmux send-keys -t "$SESSION:editor.0" "vim ." C-m
tmux send-keys -t "$SESSION:editor.1" "npm run dev" C-m
tmux send-keys -t "$SESSION:editor.2" "npm test -- --watch" C-m

# Create a second window for git
tmux new-window -t "$SESSION" -n git
tmux send-keys -t "$SESSION:git" "git status" C-m

# Select the first window and attach
tmux select-window -t "$SESSION:editor"
tmux attach-session -t "$SESSION"
```

### Try It

1. Look at `dev-layout.sh` included with this lesson.
2. Run it: `./dev-layout.sh`
3. You get a pre-built workspace instantly.

## Resizing Panes in Scripts

```bash
# Resize by percentage (tmux 3.1+)
tmux resize-pane -t "$SESSION:0.0" -x 60%

# Resize by cell count
tmux resize-pane -t "$SESSION:0.1" -y 15
```

## Selecting Layouts

```bash
# Apply a built-in layout
tmux select-layout -t "$SESSION:0" main-vertical

# Save and restore exact layouts using layout strings
LAYOUT=$(tmux display-message -t "$SESSION:0" -p '#{window_layout}')
tmux select-layout -t "$SESSION:0" "$LAYOUT"
```

## A Sessionizer Pattern

A "sessionizer" script creates or switches to a session for any project directory:

```bash
#!/usr/bin/env bash
set -euo pipefail

# Pick a project directory
DIR="${1:?Usage: sessionizer.sh <project-dir>}"
DIR=$(cd "$DIR" && pwd)  # resolve to absolute path

# Session name from directory (replace dots with underscores)
SESSION=$(basename "$DIR" | tr '.' '_')

# Create session if it doesn't exist
if ! tmux has-session -t "$SESSION" 2>/dev/null; then
    tmux new-session -d -s "$SESSION" -c "$DIR"
fi

# Attach or switch
if [ -z "${TMUX:-}" ]; then
    tmux attach-session -t "$SESSION"
else
    tmux switch-client -t "$SESSION"
fi
```

See `project-starter.sh` for a more complete version.

### Try It

1. Run `./project-starter.sh /tmp` to create a session for `/tmp`.
2. Detach, then run it again — it reattaches to the same session.

## Conditionals and Checks

```bash
# Check if a session exists
if tmux has-session -t mysession 2>/dev/null; then
    echo "Session exists"
fi

# Check if we're inside tmux
if [ -n "${TMUX:-}" ]; then
    echo "Inside tmux"
fi

# Wait for a pane's command to finish
tmux wait-for -S done
```

## Useful Commands for Scripts

| Command | Purpose |
|---------|---------|
| `tmux new-session -d -s NAME` | Create session in background |
| `tmux new-window -t S -n NAME` | Add a named window |
| `tmux split-window -h/-v -t T` | Split a pane |
| `tmux send-keys -t T "cmd" C-m` | Type and execute a command |
| `tmux select-window -t S:W` | Focus a window |
| `tmux select-pane -t S:W.P` | Focus a pane |
| `tmux resize-pane -t T -x/-y N` | Resize a pane |
| `tmux select-layout -t S:W LAYOUT` | Apply a layout |
| `tmux has-session -t S` | Check if session exists |

## Summary

| Concept | Key Takeaway |
|---------|-------------|
| `send-keys` | Automate typing into panes |
| Target syntax | `-t session:window.pane` |
| Layout scripts | Reproducible workspaces in one command |
| Sessionizer | One script to rule all your projects |
| Idempotent scripts | Check before creating, clean up old sessions |

## Next

[Lesson 08 — Pair Programming →](../08-pair-programming/playbook.md)

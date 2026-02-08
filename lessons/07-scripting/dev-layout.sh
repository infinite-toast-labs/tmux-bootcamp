#!/usr/bin/env bash
set -euo pipefail

# Lesson 07 — Dev Layout
# Builds a full development workspace with editor, server, and log panes.
# Usage: ./dev-layout.sh [project-dir]
#
# Layout:
#   Window "code":
#   ┌────────────────┬──────────────┐
#   │                │   terminal   │
#   │   editor       ├──────────────┤
#   │   (60%)        │    logs      │
#   │                │              │
#   └────────────────┴──────────────┘
#
#   Window "git":   full-screen git status

PROJECT_DIR="${1:-.}"
PROJECT_DIR=$(cd "$PROJECT_DIR" && pwd)
SESSION="dev-$(basename "$PROJECT_DIR" | tr '.' '_')"

# Clean up any previous session with this name
tmux kill-session -t "$SESSION" 2>/dev/null || true

# Create session with "code" window
tmux new-session -d -s "$SESSION" -n "code" -c "$PROJECT_DIR" \
    -x "$(tput cols)" -y "$(tput lines)"

# Split: right pane (40%)
tmux split-window -h -t "$SESSION:code" -c "$PROJECT_DIR" -l 40%

# Split right pane horizontally: top-right and bottom-right
tmux split-window -v -t "$SESSION:code.1" -c "$PROJECT_DIR" -l 50%

# Label each pane
tmux send-keys -t "$SESSION:code.0" "echo '=== Editor pane — run your editor here ==='" C-m
tmux send-keys -t "$SESSION:code.1" "echo '=== Terminal pane — run commands here ==='" C-m
tmux send-keys -t "$SESSION:code.2" "echo '=== Logs pane — tail your logs here ==='" C-m

# Create a "git" window
tmux new-window -t "$SESSION" -n "git" -c "$PROJECT_DIR"
tmux send-keys -t "$SESSION:git" "git status 2>/dev/null || echo '(not a git repo)'" C-m

# Focus the editor pane in the code window
tmux select-window -t "$SESSION:code"
tmux select-pane -t "$SESSION:code.0"

echo "=== Dev Layout ==="
echo "Session: $SESSION"
echo "Project: $PROJECT_DIR"
echo "Windows: code (3 panes), git"
echo ""

# Attach (or switch if already in tmux)
if [ -z "${TMUX:-}" ]; then
    tmux attach-session -t "$SESSION"
else
    tmux switch-client -t "$SESSION"
fi

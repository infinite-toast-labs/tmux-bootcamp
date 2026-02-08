#!/usr/bin/env bash
set -euo pipefail

# Lesson 02 — Panes Sandbox
# Sets up a multi-pane layout for practicing pane operations.
# Usage: ./sandbox.sh

SESSION="lesson-02"

# Clean up any previous practice session
tmux kill-session -t "$SESSION" 2>/dev/null || true

echo "=== Lesson 02: Panes ==="
echo ""
echo "Creating a 3-pane layout in session '$SESSION'..."
echo "Practice:"
echo "  - Navigate: Prefix → arrow keys"
echo "  - Resize:   Prefix → Ctrl-arrows / Alt-arrows"
echo "  - Zoom:     Prefix → z"
echo "  - Kill:     Prefix → x"
echo "  - Layouts:  Prefix → Space"
echo "  - Add more: Prefix → % (vertical) or Prefix → \" (horizontal)"
echo ""
echo "Launching in 2 seconds..."
sleep 2

# Create session with a vertical split, then split the right pane horizontally
tmux new-session -d -s "$SESSION" -x "$(tput cols)" -y "$(tput lines)"
tmux split-window -h -t "$SESSION"
tmux split-window -v -t "$SESSION"

# Send a label into each pane so you can tell them apart
tmux send-keys -t "${SESSION}:0.0" "echo '=== Pane 0 (left) ==='" C-m
tmux send-keys -t "${SESSION}:0.1" "echo '=== Pane 1 (top-right) ==='" C-m
tmux send-keys -t "${SESSION}:0.2" "echo '=== Pane 2 (bottom-right) ==='" C-m

# Focus the first pane
tmux select-pane -t "${SESSION}:0.0"

tmux attach-session -t "$SESSION"

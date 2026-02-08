#!/usr/bin/env bash
set -euo pipefail

# Lesson 03 — Windows Sandbox
# Creates a session with several named windows for practice.
# Usage: ./sandbox.sh

SESSION="lesson-03"

# Clean up any previous practice session
tmux kill-session -t "$SESSION" 2>/dev/null || true

echo "=== Lesson 03: Windows ==="
echo ""
echo "Creating session '$SESSION' with 3 named windows..."
echo "Practice:"
echo "  - Switch:  Prefix → n / p / 0-9"
echo "  - List:    Prefix → w"
echo "  - Rename:  Prefix → ,"
echo "  - Create:  Prefix → c"
echo "  - Kill:    Prefix → &"
echo ""
echo "Launching in 2 seconds..."
sleep 2

# Create session with first window named "editor"
tmux new-session -d -s "$SESSION" -n "editor" -x "$(tput cols)" -y "$(tput lines)"

# Add more named windows
tmux new-window -t "$SESSION" -n "server"
tmux new-window -t "$SESSION" -n "logs"

# Put something in each window so they're distinguishable
tmux send-keys -t "${SESSION}:editor" "echo '=== Editor Window — this is where you would run vim/nvim ==='" C-m
tmux send-keys -t "${SESSION}:server" "echo '=== Server Window — run your dev server here ==='" C-m
tmux send-keys -t "${SESSION}:logs" "echo '=== Logs Window — tail your logs here ==='" C-m

# Focus the first window
tmux select-window -t "${SESSION}:editor"

tmux attach-session -t "$SESSION"

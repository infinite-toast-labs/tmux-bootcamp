#!/usr/bin/env bash
set -euo pipefail

# Lesson 01 — First Session Sandbox
# Creates a fresh tmux session for practice.
# Usage: ./sandbox.sh

SESSION="lesson-01"

# Clean up any previous practice session
tmux kill-session -t "$SESSION" 2>/dev/null || true

echo "=== Lesson 01: Your First tmux Session ==="
echo ""
echo "Creating session '$SESSION'..."
echo "Once inside, try these:"
echo "  1. Run a few shell commands"
echo "  2. Detach with: Ctrl-b then d"
echo "  3. Reattach with: tmux a -t $SESSION"
echo "  4. Exit the session with: exit"
echo ""
echo "Launching in 2 seconds..."
sleep 2

tmux new-session -s "$SESSION"

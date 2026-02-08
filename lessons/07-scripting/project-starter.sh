#!/usr/bin/env bash
set -euo pipefail

# Lesson 07 — Project Starter
# Creates or attaches to a tmux session for a given project directory.
# Usage: ./project-starter.sh <project-dir>
#
# If the session already exists, it reattaches.
# If inside tmux, it switches the client instead of attaching.

print_usage() {
    echo "Usage: $(basename "$0") <project-dir>"
    echo ""
    echo "Creates (or reattaches to) a tmux session for the given project."
    echo "The session name is derived from the directory name."
}

if [ $# -lt 1 ]; then
    print_usage
    exit 1
fi

PROJECT_DIR="$1"

if [ ! -d "$PROJECT_DIR" ]; then
    echo "Error: '$PROJECT_DIR' is not a directory."
    exit 1
fi

PROJECT_DIR=$(cd "$PROJECT_DIR" && pwd)
SESSION=$(basename "$PROJECT_DIR" | tr './ ' '__')

# Create session if it doesn't exist
if tmux has-session -t "$SESSION" 2>/dev/null; then
    echo "Session '$SESSION' already exists — reattaching."
else
    echo "Creating session '$SESSION' for $PROJECT_DIR"

    # Create session with a main window
    tmux new-session -d -s "$SESSION" -n "main" -c "$PROJECT_DIR"

    # Optional: split into editor + terminal
    tmux split-window -h -t "$SESSION:main" -c "$PROJECT_DIR" -l 40%

    # Show project info
    tmux send-keys -t "$SESSION:main.0" "echo '=== Project: $PROJECT_DIR ===' && ls" C-m
    tmux send-keys -t "$SESSION:main.1" "echo '=== Terminal ===' && pwd" C-m

    # Focus the left pane
    tmux select-pane -t "$SESSION:main.0"
fi

# Attach or switch
if [ -z "${TMUX:-}" ]; then
    tmux attach-session -t "$SESSION"
else
    tmux switch-client -t "$SESSION"
fi

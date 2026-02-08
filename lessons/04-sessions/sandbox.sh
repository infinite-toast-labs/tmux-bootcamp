#!/usr/bin/env bash
set -euo pipefail

# Lesson 04 — Sessions Sandbox
# Creates multiple named sessions for practicing session management.
# Usage: ./sandbox.sh

SESSION_PREFIX="lesson-04"
SESSIONS=("${SESSION_PREFIX}-alpha" "${SESSION_PREFIX}-bravo" "${SESSION_PREFIX}-charlie")

# Clean up any previous practice sessions
for s in "${SESSIONS[@]}"; do
    tmux kill-session -t "$s" 2>/dev/null || true
done

echo "=== Lesson 04: Sessions ==="
echo ""
echo "Creating 3 sessions: ${SESSIONS[*]}"
echo "Practice:"
echo "  - List:    Prefix → s  (or tmux ls)"
echo "  - Switch:  Prefix → ) and Prefix → ("
echo "  - Rename:  Prefix → \$"
echo "  - Detach:  Prefix → d"
echo "  - Attach:  tmux a -t <name>"
echo ""
echo "Launching in 2 seconds..."
sleep 2

# Create sessions in the background
tmux new-session -d -s "${SESSIONS[0]}" -x "$(tput cols)" -y "$(tput lines)"
tmux send-keys -t "${SESSIONS[0]}" "echo '=== Session: ${SESSIONS[0]} ==='" C-m

tmux new-session -d -s "${SESSIONS[1]}" -x "$(tput cols)" -y "$(tput lines)"
tmux send-keys -t "${SESSIONS[1]}" "echo '=== Session: ${SESSIONS[1]} ==='" C-m

tmux new-session -d -s "${SESSIONS[2]}" -x "$(tput cols)" -y "$(tput lines)"
tmux send-keys -t "${SESSIONS[2]}" "echo '=== Session: ${SESSIONS[2]} ==='" C-m

# Attach to the first session
tmux attach-session -t "${SESSIONS[0]}"

# Cleanup on exit
echo ""
echo "Cleaning up practice sessions..."
for s in "${SESSIONS[@]}"; do
    tmux kill-session -t "$s" 2>/dev/null || true
done
echo "Done!"

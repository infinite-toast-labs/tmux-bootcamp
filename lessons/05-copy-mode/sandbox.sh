#!/usr/bin/env bash
set -euo pipefail

# Lesson 05 — Copy Mode Sandbox
# Fills a pane with searchable text to practice copy mode.
# Usage: ./sandbox.sh

SESSION="lesson-05"

# Clean up any previous practice session
tmux kill-session -t "$SESSION" 2>/dev/null || true

# Create a temporary script that generates practice text
PRACTICE_SCRIPT=$(mktemp)
trap 'rm -f "$PRACTICE_SCRIPT"' EXIT

cat > "$PRACTICE_SCRIPT" << 'SCRIPT'
#!/usr/bin/env bash
echo "============================================"
echo "  Copy Mode Practice — Scroll, Search, Copy"
echo "============================================"
echo ""
echo "This buffer has been filled with text for you to practice with."
echo "Try these exercises:"
echo "  1. Prefix → [       Enter copy mode"
echo "  2. g                Jump to top"
echo "  3. /ERROR           Search for ERROR"
echo "  4. n / N            Next / previous match"
echo "  5. Space → move → Enter    Select and copy text"
echo "  6. q                Exit copy mode"
echo "  7. Prefix → ]       Paste copied text"
echo ""

for i in $(seq 1 50); do
    timestamp="2025-01-15 10:$(printf '%02d' $((i % 60))):$(printf '%02d' $((i * 7 % 60)))"
    case $((i % 10)) in
        0) echo "[$timestamp] ERROR: Connection refused on port 8080" ;;
        3) echo "[$timestamp] WARN: Retrying request (attempt $i)" ;;
        7) echo "[$timestamp] ERROR: Timeout after 30s waiting for response" ;;
        *) echo "[$timestamp] INFO: Processing request #$i — status=ok bytes=$((RANDOM % 9000 + 1000))" ;;
    esac
done

echo ""
echo "--- End of log ---"
echo ""
echo "Now practice copy mode! Press Prefix → [ to start."
SCRIPT

chmod +x "$PRACTICE_SCRIPT"

echo "=== Lesson 05: Copy Mode ==="
echo ""
echo "Creating session '$SESSION' with scrollable text..."
echo "Launching in 2 seconds..."
sleep 2

tmux new-session -d -s "$SESSION" -x "$(tput cols)" -y "$(tput lines)"
tmux send-keys -t "$SESSION" "bash $PRACTICE_SCRIPT" C-m

tmux attach-session -t "$SESSION"

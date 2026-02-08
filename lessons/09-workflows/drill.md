# Lesson 09 — Real-World Workflows

This lesson covers practical tmux patterns used daily by developers, ops engineers, and anyone who lives in the terminal.

## Workflow 1: Full-Stack Development

A typical web development setup:

```
Session: "myapp"
┌─ Window "code" ──────────────────────────────┐
│ ┌──────────────────┬───────────────────────┐  │
│ │                  │  $ npm run dev         │  │
│ │  vim/nvim        ├───────────────────────┤  │
│ │                  │  $ npm test -- --watch │  │
│ └──────────────────┴───────────────────────┘  │
├─ Window "db" ────────────────────────────────┤
│   $ psql myapp_dev                            │
├─ Window "git" ───────────────────────────────┤
│   $ git log --oneline                         │
└───────────────────────────────────────────────┘
```

**Script it** (see [Lesson 07](../07-scripting/playbook.md)):

```bash
#!/usr/bin/env bash
set -euo pipefail
SESSION="myapp"
tmux kill-session -t "$SESSION" 2>/dev/null || true
tmux new-session -d -s "$SESSION" -n code -c ~/projects/myapp
tmux split-window -h -t "$SESSION:code" -c ~/projects/myapp -l 40%
tmux split-window -v -t "$SESSION:code.1" -c ~/projects/myapp
tmux send-keys -t "$SESSION:code.0" "nvim ." C-m
tmux send-keys -t "$SESSION:code.1" "npm run dev" C-m
tmux send-keys -t "$SESSION:code.2" "npm test -- --watch" C-m
tmux new-window -t "$SESSION" -n db -c ~/projects/myapp
tmux new-window -t "$SESSION" -n git -c ~/projects/myapp
tmux send-keys -t "$SESSION:git" "git status" C-m
tmux select-window -t "$SESSION:code"
tmux select-pane -t "$SESSION:code.0"
tmux attach-session -t "$SESSION"
```

> **Why?** You open your laptop, run one command, and your entire workspace is ready. Every time. No clicking.

## Workflow 2: Remote Server Operations

When managing remote servers via SSH:

```bash
# SSH into the server and immediately enter tmux
$ ssh server.example.com -t "tmux new-session -A -s ops"
```

The `-A` flag attaches to an existing session or creates a new one. The SSH `-t` flag allocates a TTY.

**The power move:** If your SSH connection drops, the tmux session survives. Just reconnect:

```bash
$ ssh server.example.com -t "tmux a -t ops"
```

Everything is exactly where you left it — running processes, open files, command history.

### Long-Running Tasks

```bash
# Start a deployment, detach, check later
$ ssh prod-server
$ tmux new-session -s deploy
$ ./deploy.sh          # takes 30 minutes
Prefix → d             # detach and go home
# ... later ...
$ ssh prod-server
$ tmux a -t deploy     # check on the deployment
```

## Workflow 3: Multi-Server Monitoring

Monitor multiple servers from one terminal:

```bash
#!/usr/bin/env bash
set -euo pipefail
SESSION="monitoring"
SERVERS=("web-1" "web-2" "db-1" "cache-1")

tmux kill-session -t "$SESSION" 2>/dev/null || true
tmux new-session -d -s "$SESSION" -n "servers"

for i in "${!SERVERS[@]}"; do
    if [ "$i" -gt 0 ]; then
        tmux split-window -t "$SESSION:servers"
    fi
    tmux send-keys -t "$SESSION:servers.$i" \
        "echo '=== ${SERVERS[$i]} ===' && ssh ${SERVERS[$i]}" C-m
done

tmux select-layout -t "$SESSION:servers" tiled
tmux attach-session -t "$SESSION"
```

### Synchronized Panes

Run the same command on all panes simultaneously:

```
Prefix → :
setw synchronize-panes on
```

Now everything you type goes to all panes. Type your command, then turn it off:

```
Prefix → :
setw synchronize-panes off
```

> **Why?** This is incredibly useful for running the same command on multiple servers (update packages, check disk space, restart services).

## Workflow 4: Persistent Workspaces

Keep different projects in separate sessions that persist across your workday:

```
$ tmux ls
frontend: 3 windows (created Mon Jan 13 09:00:00 2025)
backend: 2 windows (created Mon Jan 13 09:00:00 2025)
notes: 1 windows (created Mon Jan 13 09:15:00 2025)
infra: 2 windows (created Mon Jan 13 10:00:00 2025)
```

Switch between them instantly:

```
Prefix → s          # session picker
Prefix → (  or  )   # prev / next session
```

### Auto-Start on Login

Add to your `~/.bashrc` or `~/.zshrc`:

```bash
# Auto-attach to tmux on login (if not already inside tmux)
if command -v tmux &>/dev/null && [ -z "${TMUX:-}" ]; then
    tmux new-session -A -s main
fi
```

## Workflow 5: Log Tailing

Watch multiple log files in split panes:

```bash
#!/usr/bin/env bash
set -euo pipefail
SESSION="logs"
tmux kill-session -t "$SESSION" 2>/dev/null || true
tmux new-session -d -s "$SESSION" -n "logs"
tmux send-keys -t "$SESSION" "tail -f /var/log/syslog" C-m
tmux split-window -v -t "$SESSION"
tmux send-keys -t "$SESSION" "tail -f /var/log/nginx/access.log" C-m
tmux split-window -v -t "$SESSION"
tmux send-keys -t "$SESSION" "tail -f /var/log/nginx/error.log" C-m
tmux select-layout -t "$SESSION" even-vertical
tmux attach-session -t "$SESSION"
```

## Workflow 6: tmux + SSH Tunnels

Keep SSH tunnels alive in a dedicated tmux session:

```bash
# Create a tunnels session
$ tmux new-session -d -s tunnels

# Forward local port 5432 to a remote database
$ tmux send-keys -t tunnels "ssh -L 5432:localhost:5432 db-server -N" C-m

# Forward local port 6379 to a remote Redis
$ tmux split-window -t tunnels
$ tmux send-keys -t tunnels "ssh -L 6379:localhost:6379 cache-server -N" C-m
```

Detach and forget — your tunnels stay up.

## Tips and Tricks

### Quick Session Switching

Bind a key to fuzzy-find sessions:

```tmux
# In .tmux.conf — use fzf to pick sessions
bind-key S run-shell "tmux list-sessions -F '#S' | fzf-tmux | xargs tmux switch-client -t"
```

### Capture Pane Output

Save everything in a pane to a file:

```bash
# Capture visible pane content
Prefix → :
capture-pane -b temp -S -3000
save-buffer -b temp ~/pane-output.txt
delete-buffer -b temp
```

### Pipe Pane

Mirror a pane's output to a file in real time:

```
Prefix → :
pipe-pane -o 'cat >> ~/pane-log.txt'
```

Run again to stop piping.

## Summary

| Workflow | Key Pattern |
|----------|------------|
| Full-stack dev | Script your layout, run one command |
| Remote servers | `ssh -t server "tmux new -A -s ops"` |
| Multi-server | Synchronized panes across SSH sessions |
| Persistent work | Named sessions, `Prefix → s` to switch |
| Log monitoring | Split panes + `tail -f` |
| SSH tunnels | Dedicated session for long-running tunnels |

## You've Completed the Bootcamp!

You now know how to:

- Create and manage sessions, windows, and panes
- Navigate tmux efficiently with keyboard shortcuts
- Scroll, search, and copy text in copy mode
- Customize tmux to fit your workflow
- Script reproducible workspaces
- Share sessions for pair programming
- Apply tmux to real-world development and operations

See the [cheat sheet](../../reference/cheatsheet.md) for a quick reference of all key bindings.

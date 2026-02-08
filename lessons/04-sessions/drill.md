# Lesson 04 — Sessions

Sessions are the top level of tmux's hierarchy: **session → window → pane**. Each session is an independent workspace with its own set of windows.

> **Why?** Sessions let you compartmentalize projects. Keep a `frontend` session, a `backend` session, and a `notes` session — switch between them instantly without losing state.

## Creating Sessions

```bash
# From outside tmux
$ tmux new-session -s project-a

# From inside tmux (creates and switches to it)
Prefix → :
new-session -s project-b
```

### Try It

1. Run `./sandbox.sh` — it creates three named sessions for you.
2. Or create them manually:
   ```bash
   $ tmux new-session -d -s alpha
   $ tmux new-session -d -s bravo
   $ tmux new-session -s charlie
   ```

## Listing Sessions

```bash
$ tmux ls
```

Or from inside tmux:

```
Prefix → s
```

This opens an interactive session picker. Use arrow keys and Enter to switch.

### Try It

1. Inside tmux, press `Prefix → s`.
2. You should see all three sessions. Navigate with arrows and press Enter to switch.

## Detaching

```
Prefix → d
```

The session keeps running. All processes continue in the background.

> **Why?** This is tmux's superpower. SSH into a server, start a long build, detach, go home, reattach — the build is still running.

## Attaching

```bash
# Attach to a specific session
$ tmux attach -t alpha

# Attach to the most recent session
$ tmux attach
```

### Try It

1. Detach with `Prefix → d`.
2. Run `tmux ls` to confirm all sessions are alive.
3. Attach to a different session: `tmux a -t bravo`.

## Switching Sessions (From Inside tmux)

| Keys | Action |
|------|--------|
| `Prefix → s` | Interactive session picker |
| `Prefix → (` | Previous session |
| `Prefix → )` | Next session |
| `Prefix → L` | Last (most recent) session |

### Try It

1. Press `Prefix → )` to cycle to the next session.
2. Press `Prefix → L` to toggle back.

## Renaming Sessions

```
Prefix → $
```

Type the new name and press Enter.

### Try It

1. Press `Prefix → $`.
2. Type `main-project` and press Enter.
3. Check with `Prefix → s` — the name has changed.

## Killing Sessions

```bash
# From outside tmux
$ tmux kill-session -t alpha

# Kill all sessions except the current one
$ tmux kill-session -a

# Kill the tmux server (all sessions)
$ tmux kill-server
```

From inside tmux, you can also use:

```
Prefix → :
kill-session
```

### Try It

1. Detach from tmux.
2. Run `tmux kill-session -t bravo`.
3. Verify with `tmux ls` — only the remaining sessions are listed.

## Nested Sessions

If you try to run `tmux` inside tmux, you'll get a warning. If you genuinely need nested sessions (e.g., tmux over SSH):

```bash
$ tmux new-session  # fails inside tmux
$ TMUX='' tmux new-session  # workaround (use with care)
```

To send prefix to the inner tmux, press the prefix twice:

```
Prefix → Prefix → <key>     # sends to inner tmux
```

## Summary

| Action | Keys / Command |
|--------|---------------|
| New session | `tmux new-session -s NAME` |
| List sessions | `tmux ls` / `Prefix → s` |
| Detach | `Prefix → d` |
| Attach | `tmux a -t NAME` |
| Next / prev session | `Prefix → )` / `Prefix → (` |
| Last session | `Prefix → L` |
| Rename session | `Prefix → $` |
| Kill session | `tmux kill-session -t NAME` |

## Next

[Lesson 05 — Copy Mode →](../05-copy-mode/playbook.md)

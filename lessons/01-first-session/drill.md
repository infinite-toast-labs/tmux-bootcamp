# Lesson 01 — Your First tmux Session

## What Is tmux?

tmux (terminal multiplexer) lets you:

- Run multiple terminal sessions inside one window
- Detach from sessions and reattach later (even after SSH disconnects)
- Split your terminal into panes and windows

> **Why?** Without tmux your work dies when the terminal closes. With tmux your sessions persist on the server — you just reconnect.

## The Prefix Key

Almost every tmux command starts with a **prefix key** — by default `Ctrl-b`.

You press the prefix, release it, then press the command key. This guide writes that as:

```
Prefix → <key>
```

For example, `Prefix → d` means: press `Ctrl-b`, release, then press `d`.

> **Why?** The prefix prevents tmux keybindings from colliding with your shell and editor keybindings. Think of it as a "tmux, listen up!" signal.

## Starting a Session

```bash
# Start a new unnamed session
$ tmux

# Start a named session (recommended)
$ tmux new-session -s work
```

> **Why?** Naming sessions makes them easy to find when you have several running.

### Try It

1. Open your terminal.
2. Run `tmux new-session -s bootcamp`.
3. You should see a green status bar at the bottom — you're inside tmux!

## The Status Bar

The bottom bar shows:

```
[bootcamp] 0:bash*                           "hostname" 14:32
```

- `[bootcamp]` — session name
- `0:bash*` — window number and name (`*` = active)
- Right side — hostname and time

## Running Commands Inside tmux

Everything works normally — tmux just wraps your shell. Try some commands:

```bash
$ echo "Hello from tmux!"
$ ls
$ whoami
```

## Detaching from a Session

Detaching leaves the session running in the background.

```
Prefix → d
```

You'll be dropped back to your original shell and see:

```
[detached (from session bootcamp)]
```

### Try It

1. Inside your `bootcamp` session, press `Prefix → d`.
2. You're back outside tmux. The session is still alive!

## Listing Sessions

```bash
$ tmux list-sessions
# or shorthand
$ tmux ls
```

### Try It

1. Run `tmux ls` — you should see your `bootcamp` session listed.

## Reattaching to a Session

```bash
# Attach to a specific session
$ tmux attach-session -t bootcamp
# or shorthand
$ tmux a -t bootcamp
```

### Try It

1. Run `tmux a -t bootcamp`.
2. You're back where you left off — any running processes continued while you were away.

## Killing a Session

When you're done with a session:

```bash
# From outside tmux
$ tmux kill-session -t bootcamp

# From inside tmux — just exit the last shell
$ exit
```

### Try It

1. Inside the `bootcamp` session, type `exit`.
2. The session is gone. Verify with `tmux ls`.

## Summary

| Action | Command / Keys |
|--------|---------------|
| New named session | `tmux new-session -s NAME` |
| Detach | `Prefix → d` |
| List sessions | `tmux ls` |
| Attach | `tmux a -t NAME` |
| Kill session | `tmux kill-session -t NAME` |

## Next

[Lesson 02 — Panes →](../02-panes/playbook.md)

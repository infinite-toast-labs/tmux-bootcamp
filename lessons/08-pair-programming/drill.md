# Lesson 08 — Pair Programming

tmux lets multiple people share a terminal session in real time. Both users see the same output and can type — it's like Google Docs for your terminal.

> **Why?** Screen sharing adds latency and eats bandwidth. A shared tmux session is instant, low-bandwidth, and both people can type. It's the fastest way to pair program remotely.

## How It Works

tmux sessions are managed by a server process. By default the server communicates through a socket at `/tmp/tmux-$UID/default`. By creating a **named socket** in a shared location, multiple users can connect to the same tmux server.

## Method 1: Same User (Simplest)

If both people SSH into the same user account:

**Person A** — create the session:

```bash
$ tmux new-session -s pair
```

**Person B** — attach to the same session:

```bash
$ tmux attach-session -t pair
```

Both users now share the same view. When one types, the other sees it.

### Independent Views

By default, both clients are locked to the same window. To let each person view different windows independently:

```bash
# Person B attaches with independent window selection
$ tmux new-session -t pair -s pair-b
```

This creates a new session (`pair-b`) that shares the same windows as `pair`, but each client can switch windows independently.

### Try It

1. Open two terminal windows.
2. In terminal 1: `tmux new-session -s pair`
3. In terminal 2: `tmux attach-session -t pair`
4. Type in one terminal — watch it appear in the other.

## Method 2: Different Users via Shared Socket

When two different Unix users need to share a session:

**Step 1:** Create a shared directory:

```bash
$ sudo mkdir -p /tmp/tmux-shared
$ sudo chmod 777 /tmp/tmux-shared
```

**Step 2 — Person A** starts tmux with a named socket:

```bash
$ tmux -S /tmp/tmux-shared/pair-socket new-session -s pair
```

**Step 3:** Make the socket accessible:

```bash
$ chmod 777 /tmp/tmux-shared/pair-socket
```

**Step 4 — Person B** attaches via the same socket:

```bash
$ tmux -S /tmp/tmux-shared/pair-socket attach-session -t pair
```

> **Why a socket?** Normally each user's tmux server is private. The `-S` flag tells tmux to use a shared socket path that both users can access.

## Read-Only Attach

To let someone watch without being able to type:

```bash
# Person B attaches as read-only
$ tmux -S /tmp/tmux-shared/pair-socket attach-session -t pair -r
```

The `-r` flag makes the session read-only for that client.

> **Why?** Great for teaching, demos, or letting a senior dev watch a junior work without accidentally typing.

## Practical Setup for Remote Pairing

A common workflow for remote pairing:

1. Both developers SSH into a shared server (or use a cloud dev environment).
2. Person A creates the session.
3. Person B attaches.
4. Use a voice call (phone, Discord, etc.) alongside the shared terminal.

### Using tmate (Easier Alternative)

[tmate](https://tmate.io/) is a fork of tmux designed for sharing. It generates a unique URL that your pair can connect to:

```bash
$ tmate
# Outputs something like:
# ssh ro-XXXX@nyc1.tmate.io    (read-only)
# ssh XXXX@nyc1.tmate.io       (read-write)
```

No server setup required — tmate handles the networking.

## Security Considerations

- **Shared sockets** give full terminal access. Only share with trusted users.
- **Read-only mode** (`-r`) prevents input but the user can still see all output (including secrets typed in the terminal).
- **tmate** routes traffic through third-party servers. For sensitive work, use direct SSH + tmux sockets.
- **Clean up** sockets when you're done: `rm /tmp/tmux-shared/pair-socket`

## Ending a Pair Session

```bash
# Person A or B can detach without affecting the other:
Prefix → d

# To end the session entirely:
$ tmux -S /tmp/tmux-shared/pair-socket kill-session -t pair

# Clean up the socket
$ rm -f /tmp/tmux-shared/pair-socket
```

## Summary

| Scenario | How |
|----------|-----|
| Same user, same view | `tmux a -t SESSION` |
| Same user, independent windows | `tmux new-session -t SESSION -s NEW` |
| Different users | `-S /shared/socket` |
| Read-only viewer | `tmux a -t SESSION -r` |
| Easy remote sharing | Use `tmate` |

## Next

[Lesson 09 — Workflows →](../09-workflows/playbook.md)

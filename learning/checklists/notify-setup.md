# iMessage Setup — Fold Coaching Texts

Daily + urgent task texts to your iPhone via **Messages** (iMessage to self). Free. Mac must be on at send time.

---

## Prerequisites

| Requirement | Check |
|---|---|
| Mac and iPhone same Apple ID | |
| Messages signed in on Mac | |
| You can iMessage yourself manually | Messages → new → your number |
| Mac timezone = IST (or edit plist Hour) | System Settings → General → Date & Time |

---

## Step 1 — Configure env

```bash
cp "/Users/apple/Documents/Claude Apps/Concepts/Fold/scripts/.env.example" ~/.fold-notify.env
```

Edit `~/.fold-notify.env`:

```
FOLD_ROOT="/Users/apple/Documents/Claude Apps/Concepts/Fold"
IMESSAGE_TO="+91XXXXXXXXXX"
```

Use the exact number or Apple ID email you text yourself with.

---

## Step 2 — Allow Messages automation

First run will prompt for permission. If blocked:

1. **System Settings → Privacy & Security → Automation**
2. Enable **Messages** for **Terminal** (or **bash**)

Also ensure **System Settings → Privacy & Security → Full Disk Access** includes Terminal if Messages fails silently.

---

## Step 3 — Test (dry run, no send)

```bash
chmod +x "/Users/apple/Documents/Claude Apps/Concepts/Fold/scripts/notify-next-task.sh"
"/Users/apple/Documents/Claude Apps/Concepts/Fold/scripts/notify-next-task.sh" --dry-run
```

You should see today's digest text in the terminal.

---

## Step 4 — Test (real iMessage)

```bash
"/Users/apple/Documents/Claude Apps/Concepts/Fold/scripts/notify-next-task.sh" --test
```

Check iPhone **Messages** — `[TEST]` message should arrive within ~10 seconds.

---

## Step 5 — Enable daily schedule

```bash
cp "/Users/apple/Documents/Claude Apps/Concepts/Fold/scripts/com.fold.notify.daily.plist" ~/Library/LaunchAgents/
cp "/Users/apple/Documents/Claude Apps/Concepts/Fold/scripts/com.fold.notify.urgent.plist" ~/Library/LaunchAgents/

launchctl load ~/Library/LaunchAgents/com.fold.notify.daily.plist
launchctl load ~/Library/LaunchAgents/com.fold.notify.urgent.plist
```

| Job | When | What |
|---|---|---|
| `com.fold.notify.daily` | 9:00 AM daily (Mac local time) | Full digest |
| `com.fold.notify.urgent` | Every 6 hours | Urgent only if quiz pending 48h+ or due date passed |

---

## Manual commands

```bash
# Send today's digest now
"/Users/apple/Documents/Claude Apps/Concepts/Fold/scripts/notify-next-task.sh"

# Urgent check only
"/Users/apple/Documents/Claude Apps/Concepts/Fold/scripts/notify-next-task.sh" --urgent-only

# Preview without sending
"/Users/apple/Documents/Claude Apps/Concepts/Fold/scripts/notify-next-task.sh" --dry-run
```

---

## Stop / uninstall schedule

```bash
launchctl unload ~/Library/LaunchAgents/com.fold.notify.daily.plist
launchctl unload ~/Library/LaunchAgents/com.fold.notify.urgent.plist
```

---

## Logs

| File | Content |
|---|---|
| `~/Library/Logs/fold-notify-daily.log` | Daily job stdout |
| `~/Library/Logs/fold-notify-daily.err.log` | Daily job errors |
| `~/Library/Logs/fold-notify-urgent.log` | Urgent job stdout |
| `~/.fold-notify-state` | Timestamps (pending_since, last urgent sent) |

---

## What the text includes

Reads live from your project files:

- **Phase** — `References/CLAUDE.md`
- **Today's task** — first unchecked gate item in current phase playbook
- **Quiz status** — `learning/learning-log.md`
- **Gate progress** — e.g. `0/4` checklist items done
- **Due date** — from CLAUDE.md (set `Phase 0 due date: YYYY-MM-DD`)

---

## Honest limits

- **Mac asleep/off** → no text that day
- **Urgent spam guard** → max one urgent text per 24h (`MIN_URGENT_INTERVAL_HOURS`)
- **Due date format** → use `YYYY-MM-DD` in CLAUDE.md for reliable parsing
- **Not SMS** → iMessage only (blue bubbles); falls back to SMS only if iMessage unavailable

---

## Troubleshooting

| Problem | Fix |
|---|---|
| No message on iPhone | Mac awake? Messages open once? Check `.err.log` |
| "participant not found" | Wrong `IMESSAGE_TO` — use number you iMessage yourself with |
| Permission denied | Automation → allow Terminal → Messages |
| Wrong time | Mac timezone or edit `Hour` in daily plist |

---

## Update phase due date

In `References/CLAUDE.md`, change:

```
- Phase 0 due date: 2026-07-14
```

Script will include it in every digest and trigger urgent if passed.

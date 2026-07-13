# AGENTS.md

## Cursor Cloud specific instructions

This repo is a **design/research coaching workspace** for the "Fold" study-tool project, not a
compiled application. It is mostly Markdown docs plus two runnable artifacts. There is **no package
manager, build step, test framework, or lint config** — so the startup update script is a no-op.

### What's runnable

- `learning/portal.html` — a self-contained static HTML learning app (vanilla JS + `localStorage`,
  no external deps). This is the interactive "app": Start / Lesson / Teach-back / Quiz tabs.
  - Run it: serve the repo root and open the page, e.g. `python3 -m http.server 8080` then visit
    `http://localhost:8080/learning/portal.html`. Opening the file directly (`file://`) also works,
    but serve over HTTP for parity with a browser environment.
  - Core flow to smoke-test: switch tabs, type into the Teach-back textarea + "Save my answer"
    (persists to `localStorage`), and complete the 5-question Quiz (4/5 passes).
- `scripts/notify-next-task.sh` — a coaching-digest notifier. It **parses the Markdown docs**
  (`References/CLAUDE.md`, `References/student-tool-playbook.md`, `learning/learning-log.md`) to build
  a status message.
  - **macOS-only send path**: the actual delivery uses `osascript` + Messages.app (iMessage), so a
    real send only works on macOS. On Linux (the cloud VM), always use `--dry-run`.
  - Safe to run anywhere: `./scripts/notify-next-task.sh --dry-run --test` prints the digest without
    sending. `bash -n scripts/notify-next-task.sh` is the closest thing to a lint (no `shellcheck`
    installed by default).
  - Config comes from `~/.fold-notify.env` (see `scripts/.env.example`); without it, `FOLD_ROOT`
    defaults to the repo root, which is fine for `--dry-run`.
- `scripts/com.fold.notify.*.plist` — macOS `launchd` schedules for the notifier; not usable on the
  cloud VM.

### Notes

- `.env` and `*.local.env` are gitignored; no secrets are required to run or demo anything here.
- Since there is no build/test tooling, "testing" a change means: for the portal, load it in a
  browser and exercise the tabs/quiz; for the script, run it with `--dry-run --test` and read the
  printed digest.

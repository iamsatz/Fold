# Fold

Workspace for Fold, a local-first study tool for students that Satz is designing as a case study. There is no app code yet: the repo holds the playbook, a hypothesis PRD, decision logs, lessons and a small iMessage reminder script. Claude works here as a strict design coach, not an assistant.

## Coaching contract

The coaching contract, AI boundary rule, current project state and session ritual live in `References/CLAUDE.md`. It is imported here so it applies in every session, not only when files in `References/` are read.

@References/CLAUDE.md

## Folder map

- `MY-PLAN.md`: Satz's plain-language to-do list (Learn, then Plan, then Build).
- `References/`: `student-tool-playbook.md` (phases, checklist gates, decision log format), `learning-track.md` (curriculum, quiz and teach-back rules), `PRD-v0.md` (hypothesis PRD; `[TBD-P1]` sections are not validated).
- `project/`: case-study deliverables. `decisions/` (decision log, AI boundary, open questions), `references/` (desk research), `research/`, `sketches/`, `tests/`. See `project/README.md`.
- `learning/`: `learning-log.md` (quiz and teach-back results), `lessons/`, `checklists/`, `portal.html`.
- `scripts/`: `notify-next-task.sh` sends a daily or urgent coaching digest to Satz by iMessage. Two launchd plists schedule it. `.env.example` documents its settings.

## Commands

No build or test step. Markdown and one static HTML page.

- Preview the digest without sending: `scripts/notify-next-task.sh --dry-run` (also `--test`, `--urgent-only`).
- Setup steps for the reminders: `learning/checklists/notify-setup.md`.

## Constraints

- `notify-next-task.sh` parses these files with `sed`/`awk`, so keep their formats when editing:
  - `References/CLAUDE.md`: the `- Current phase: **...**` and `- Phase 0 due date: ...` lines.
  - `References/student-tool-playbook.md`: `# PHASE N` headings and the `- [ ]` / `- [x]` items under `### Checklist Gate`.
  - `learning/learning-log.md`: the first table (Date, Phase, Lesson, ..., Verdict columns) above `## Quiz attempts`.
- Real reminder settings (phone number) live in `~/.fold-notify.env`, outside the repo. `.env` is gitignored; never commit a filled-in copy.
- The launchd plists point at the original checkout path, not this folder.

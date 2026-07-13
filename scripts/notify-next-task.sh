#!/usr/bin/env bash
# Fold coaching digest → iMessage to self (Messages.app)
# Usage: notify-next-task.sh [--test] [--dry-run] [--urgent-only]

set -euo pipefail

ENV_FILE="${FOLD_NOTIFY_ENV:-$HOME/.fold-notify.env}"
STATE_FILE="${FOLD_NOTIFY_STATE:-$HOME/.fold-notify-state}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_FOLD_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

MODE="daily"
DRY_RUN=0

for arg in "$@"; do
  case "$arg" in
    --test) MODE="test" ;;
    --dry-run) DRY_RUN=1 ;;
    --urgent-only) MODE="urgent" ;;
    --help|-h)
      echo "Usage: $0 [--test] [--dry-run] [--urgent-only]"
      exit 0
      ;;
  esac
done

if [[ -f "$ENV_FILE" ]]; then
  # shellcheck disable=SC1090
  source "$ENV_FILE"
fi

FOLD_ROOT="${FOLD_ROOT:-$DEFAULT_FOLD_ROOT}"
IMESSAGE_TO="${IMESSAGE_TO:-}"
URGENT_HOURS="${URGENT_HOURS:-48}"
MIN_URGENT_INTERVAL_HOURS="${MIN_URGENT_INTERVAL_HOURS:-24}"

CLAUDE_MD="$FOLD_ROOT/References/CLAUDE.md"
PLAYBOOK="$FOLD_ROOT/References/student-tool-playbook.md"
LEARNING_LOG="$FOLD_ROOT/learning/learning-log.md"

log() { printf '[fold-notify] %s\n' "$*" >&2; }

require_file() {
  if [[ ! -f "$1" ]]; then
    log "ERROR: missing file: $1"
    exit 1
  fi
}

extract_phase() {
  sed -n 's/^- Current phase: \*\*\(.*\)\*\*.*/\1/p' "$CLAUDE_MD" | head -1
}

extract_due_date() {
  sed -n 's/^- Phase 0 due date: //p' "$CLAUDE_MD" | head -1 | sed 's/^\[SATEESH: SET DATE\]$/not set yet/'
}

extract_quiz_status() {
  awk -F'|' '
    /^## Quiz attempts/ { exit }
    /^\| Date \|/ || /^\|---/ { next }
    /^\|/ && $3 ~ /[0-9]/ {
      gsub(/^[\| ]+|[\| ]+$/, "", $8)
      if ($8 != "" && $8 != "Verdict") print $8
    }
  ' "$LEARNING_LOG" | head -1
}

extract_lesson_pending() {
  awk -F'|' '
    /^## Quiz attempts/ { exit }
    /^\| Date \|/ || /^\|---/ { next }
    /^\|/ && $3 ~ /[0-9]/ {
      gsub(/^[\| ]+|[\| ]+$/, "", $4)
      gsub(/^[\| ]+|[\| ]+$/, "", $8)
      if ($8 ~ /Pending/i) print $4
    }
  ' "$LEARNING_LOG" | head -1
}

phase_number() {
  echo "$1" | sed -n 's/.*Phase \([0-9][0-9]*\).*/\1/p'
}

next_unchecked_gate_task() {
  local phase_num="$1"
  awk -v p="$phase_num" '
    BEGIN { in_phase=0; in_gate=0 }
    $0 ~ "^# PHASE " p "[^0-9]" { in_phase=1; in_gate=0; next }
    in_phase && /^# PHASE / && $0 !~ ("^# PHASE " p "[^0-9]") { exit }
    in_phase && /^### Checklist Gate/ { in_gate=1; next }
    in_phase && in_gate && /^### / { exit }
    in_phase && in_gate && /^- \[ \] / {
      sub(/^- \[ \] /, "")
      print
      exit
    }
  ' "$PLAYBOOK"
}

gate_progress() {
  local phase_num="$1"
  awk -v p="$phase_num" '
    BEGIN { in_phase=0; in_gate=0; done=0; total=0 }
    $0 ~ "^# PHASE " p "[^0-9]" { in_phase=1; in_gate=0; next }
    in_phase && /^# PHASE / && $0 !~ ("^# PHASE " p "[^0-9]") { exit }
    in_phase && /^### Checklist Gate/ { in_gate=1; next }
    in_phase && in_gate && /^### / { exit }
    in_phase && in_gate && /^- \[ \] / { total++; next }
    in_phase && in_gate && /^- \[x\]/ { total++; done++; next }
    END { if (total > 0) printf "%d/%d", done, total; else print "?/?" }
  ' "$PLAYBOOK"
}

state_get() {
  local key="$1"
  if [[ -f "$STATE_FILE" ]]; then
    grep "^${key}=" "$STATE_FILE" 2>/dev/null | tail -1 | cut -d= -f2- || true
  fi
}

state_set() {
  local key="$1"
  local value="$2"
  touch "$STATE_FILE"
  if grep -q "^${key}=" "$STATE_FILE" 2>/dev/null; then
    if [[ "$(uname)" == "Darwin" ]]; then
      sed -i '' "s|^${key}=.*|${key}=${value}|" "$STATE_FILE"
    else
      sed -i "s|^${key}=.*|${key}=${value}|" "$STATE_FILE"
    fi
  else
    echo "${key}=${value}" >> "$STATE_FILE"
  fi
}

hours_since() {
  local epoch="$1"
  local now
  now=$(date +%s)
  echo $(( (now - epoch) / 3600 ))
}

due_date_passed() {
  local due="$1"
  [[ "$due" == "not set yet" ]] && return 1
  [[ "$due" == *"SET DATE"* ]] && return 1
  local due_epoch
  due_epoch=$(date -j -f "%Y-%m-%d" "$due" +%s 2>/dev/null) || \
  due_epoch=$(date -j -f "%d-%m-%Y" "$due" +%s 2>/dev/null) || \
  due_epoch=$(date -d "$due" +%s 2>/dev/null) || return 1
  local now
  now=$(date +%s)
  [[ "$now" -gt "$due_epoch" ]]
}

build_message() {
  local urgent_title="${1:-}"
  local phase due_date next_task progress quiz lesson verdict
  phase=$(extract_phase)
  due_date=$(extract_due_date)
  local pnum
  pnum=$(phase_number "$phase")
  next_task=$(next_unchecked_gate_task "$pnum")
  progress=$(gate_progress "$pnum")
  verdict=$(extract_quiz_status)
  lesson=$(extract_lesson_pending)

  [[ -z "$next_task" ]] && next_task="Review playbook for next gate item"
  [[ -z "$verdict" ]] && verdict="none logged"

  local date_str header
  date_str=$(date "+%a %d %b")
  if [[ -n "$urgent_title" ]]; then
    header="⚠️ Fold — ${urgent_title}"
  else
    header="Fold — ${date_str}"
  fi

  cat <<EOF
${header}

Phase: ${phase}
Today: ${next_task}
Quiz: ${lesson:-—} — ${verdict}
Gate: ${progress} checklist items done
Due: ${due_date}
EOF
}

send_imessage() {
  local body="$1"

  if [[ "$DRY_RUN" -eq 1 ]]; then
    log "DRY RUN — would send to ${IMESSAGE_TO:-<not set>}:"
    printf '%s\n' "$body"
    return 0
  fi

  if [[ -z "$IMESSAGE_TO" ]]; then
    log "ERROR: IMESSAGE_TO not set. Copy scripts/.env.example to ~/.fold-notify.env"
    exit 1
  fi

  local escaped
  escaped=$(printf '%s' "$body" | sed 's/\\/\\\\/g' | sed 's/"/\\"/g')

  osascript <<APPLESCRIPT
tell application "Messages"
  set targetService to 1st account whose service type = iMessage
  set targetBuddy to participant "$IMESSAGE_TO" of targetService
  send "$escaped" to targetBuddy
end tell
APPLESCRIPT
}

should_send_urgent() {
  local verdict
  verdict=$(extract_quiz_status)
  local due
  due=$(extract_due_date)
  local urgent_reason=""

  if [[ "$verdict" =~ [Pp]ending ]]; then
    local pending_since
    pending_since=$(state_get "pending_since")
    if [[ -z "$pending_since" ]]; then
      state_set "pending_since" "$(date +%s)"
      return 1
    fi
    local hours
    hours=$(hours_since "$pending_since")
    if [[ "$hours" -ge "$URGENT_HOURS" ]]; then
      urgent_reason="quiz_pending"
    fi
  else
    state_set "pending_since" ""
  fi

  if due_date_passed "$due"; then
    urgent_reason="due_date_passed"
  fi

  [[ -z "$urgent_reason" ]] && return 1

  local last_urgent
  last_urgent=$(state_get "last_urgent_sent")
  if [[ -n "$last_urgent" ]]; then
    local hours_since_urgent
    hours_since_urgent=$(hours_since "$last_urgent")
    if [[ "$hours_since_urgent" -lt "$MIN_URGENT_INTERVAL_HOURS" ]]; then
      log "Urgent suppressed (sent ${hours_since_urgent}h ago)"
      return 1
    fi
  fi

  echo "$urgent_reason"
  return 0
}

main() {
  require_file "$CLAUDE_MD"
  require_file "$PLAYBOOK"
  require_file "$LEARNING_LOG"

  local body prefix=""

  case "$MODE" in
    test)
      body=$(build_message)
      body="[TEST] ${body}"
      log "Sending test message..."
      send_imessage "$body"
      log "Done."
      exit 0
      ;;
    urgent)
      local reason urgent_title=""
      reason=$(should_send_urgent) || { log "No urgent message needed."; exit 0; }
      case "$reason" in
        quiz_pending) urgent_title="quiz still pending" ;;
        due_date_passed) urgent_title="due date passed" ;;
      esac
      body=$(build_message "$urgent_title")
      send_imessage "$body"
      state_set "last_urgent_sent" "$(date +%s)"
      log "Urgent message sent ($reason)."
      ;;
    daily|*)
      body=$(build_message)
      send_imessage "$body"
      state_set "last_daily_sent" "$(date +%s)"
      log "Daily digest sent."

      local reason urgent_title=""
      if reason=$(should_send_urgent); then
        case "$reason" in
          quiz_pending) urgent_title="quiz still pending" ;;
          due_date_passed) urgent_title="due date passed" ;;
        esac
        body=$(build_message "$urgent_title")
        send_imessage "$body"
        state_set "last_urgent_sent" "$(date +%s)"
        log "Urgent message also sent ($reason)."
      fi
      ;;
  esac
}

main "$@"

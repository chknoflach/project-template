#!/usr/bin/env bash
# Reports the routines in routines/AGENTS.md whose "Next run" is today or past,
# and flags any non-empty "Next run" entry that isn't a valid YYYY-MM-DD date.
# Prints nothing when none are due. Runs at session start (Claude Code hook in
# .claude/settings.json); other agents run it by hand.
set -u

root="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/.." && pwd)}"
file="$root/routines/AGENTS.md"
[ -f "$file" ] || exit 0

today=$(date +%Y-%m-%d)
to_epoch() {
  local d="$1"
  local s
  s=$(date -j -f %Y-%m-%d "$d" +%s 2>/dev/null || date -d "$d" +%s 2>/dev/null) || return 1
  # Verify round-trip so invalid calendar dates (e.g. 2026-02-31) don't silently roll over.
  local back
  back=$(date -j -r "$s" +%Y-%m-%d 2>/dev/null || date -d "@$s" +%Y-%m-%d 2>/dev/null) || return 1
  [ "$back" = "$d" ] || return 1
  echo "$s"
}
plus_days() { date -j -v+"$1"d +%Y-%m-%d 2>/dev/null || date -d "+$1 days" +%Y-%m-%d; }
now_s=$(to_epoch "$today")

due=()
bad=()
while IFS=$'\t' read -r check every next; do
  [ -z "$next" ] && continue   # not scheduled
  if [[ "$next" =~ ^([0-9]{4}-[0-9]{2}-[0-9]{2})$ ]]; then
    if ! next_s=$(to_epoch "$next"); then
      bad+=("- $check: INVALID date '$next' in routines/AGENTS.md (expected YYYY-MM-DD)")
      continue
    fi
  else
    bad+=("- $check: INVALID date '$next' in routines/AGENTS.md (expected YYYY-MM-DD)")
    continue
  fi
  (( next_s > now_s )) && continue
  late=$(( (now_s - next_s) / 86400 ))
  if (( late == 0 )); then
    due+=("- $check: due today")
  else
    due+=("- $check: MISSED, due $next ($late days ago)")
  fi
  [[ "$every" =~ ^[0-9]+$ ]] && due[${#due[@]}-1]+=" → afterwards set Next run to $(plus_days "$every")"
done < <(awk -F'|' '
  /^\|/ {
    for (i = 2; i <= 4; i++) gsub(/^[ \t]+|[ \t]+$/, "", $i)
    if ($2 == "Routine" || $2 ~ /^-+$/) next
    if ($2 != "") print $2 "\t" $3 "\t" $4
  }
' "$file")

(( ${#due[@]} == 0 && ${#bad[@]} == 0 )) && exit 0

if (( ${#due[@]} > 0 )); then
  echo "Routines due (routines/AGENTS.md):"
  printf '%s\n' "${due[@]}"
fi
if (( ${#bad[@]} > 0 )); then
  echo "Routines with invalid Next run dates (routines/AGENTS.md):"
  printf '%s\n' "${bad[@]}"
fi

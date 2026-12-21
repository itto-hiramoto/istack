#!/usr/bin/env bash
# Checks that every file and skill the skills and the hook refer to exists.
# Exit status: 0 if all exist, 1 if any is missing.
set -euo pipefail
cd "$(dirname "$0")/.."

missing_count=0
report_missing() {
  echo "$1: $2" >&2
  missing_count=$((missing_count + 1))
}

for skill_file in skills/*/SKILL.md; do
  skill_dir=$(dirname "$skill_file")
  while IFS= read -r path; do
    [[ -f "$skill_dir/$path" ]] || report_missing "$skill_file" "$path"
  done < <(grep -o '`\.\./[^`]*`' "$skill_file" | tr -d '`' | sort -u)
done

for text_file in skills/*/SKILL.md *.md; do
  while IFS= read -r skill_name; do
    [[ -f "skills/$skill_name/SKILL.md" ]] || report_missing "$text_file" "/istack:$skill_name"
  done < <(grep -o '/istack:[a-z][a-z-]*' "$text_file" | sed 's|^/istack:||' | sort -u)
done

while IFS= read -r path; do
  [[ -f "$path" ]] || report_missing "hooks/hooks.json" "$path"
done < <(grep -o '\${CLAUDE_PLUGIN_ROOT}/[^"\\]*\.md' hooks/hooks.json | sed 's|^\${CLAUDE_PLUGIN_ROOT}/||' | sort -u)

if (( missing_count > 0 )); then
  exit 1
fi

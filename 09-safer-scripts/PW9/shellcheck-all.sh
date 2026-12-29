#!/bin/bash
# PW9 – 6: run shellcheck on every script of the course.
# Install it first: sudo apt install shellcheck
set -euo pipefail
command -v shellcheck > /dev/null || { echo "shellcheck is not installed: sudo apt install shellcheck" >&2; exit 1; }

root=$(cd "$(dirname "$0")/../.." && pwd)
fails=0
while IFS= read -r -d '' f; do
    if shellcheck -S warning "$f" > /dev/null; then
        echo "ok    ${f#"$root"/}"
    else
        echo "WARN  ${f#"$root"/}"
        fails=$((fails + 1))
    fi
done < <(find "$root" -path "$root/00-my-old-scripts" -prune -o -name '*.sh' -print0 | sort -z)
echo "$fails file(s) with warnings (run: shellcheck FILE to see them)"
# Several course scripts show a WRONG example ON PURPOSE (unquoted $var, $(ls)...):
# those warnings are the lesson, not a bug.

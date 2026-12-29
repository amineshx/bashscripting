#!/bin/bash
# =============================================================================
# 07-grep-sed.sh  —  Slide 46: the same regex outside Bash: grep -E and sed -E
# =============================================================================
#
#  grep -E 'regex' file     lines that match
#     -o   print only the matching PART (one per line)
#     -i   ignore case
#     -v   lines that do NOT match
#     -c   count matching lines
#     -q   quiet: no output, just the exit status -> use it in if
#
#  sed -E 's|regex|replacement|'   \1 \2 \3 = the groups (like BASH_REMATCH)
#     any character can be the separator: | is easier than / for paths/dates
#
#  USE grep -Eo to find EVERY match in a file (much simpler than a =~ loop).
# =============================================================================

log=$(mktemp)
cat > "$log" <<'LOG'
10.0.0.1 - GET /index.html 200
192.168.1.20 - GET /login 401
10.0.0.1 - POST /login 200
LOG

echo "--- count IP addresses"
grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' "$log" | sort | uniq -c

echo "--- options"
echo "lines with login (-c): $(grep -Ec 'login' "$log")"
echo "not 200 (-v):"; grep -Ev ' 200$' "$log"
echo "case-insensitive (-i):"; grep -Ei 'post' "$log"

echo "--- reorder a date with sed groups"
echo "2026-12-21" | sed -E 's|([0-9]{4})-([0-9]{2})-([0-9]{2})|\3/\2/\1|'

echo "--- grep -q as a condition"
if grep -Eq '^root:' /etc/passwd; then
    echo "user root exists"
fi
rm -f "$log"

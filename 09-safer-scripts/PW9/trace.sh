#!/bin/bash
# PW9 – 5: trace with bash -x and a custom PS4, catch a missing done with bash -n.
here=$(dirname "$0")
echo "=== trace of table-main.sh 3 2 with file:line"
PS4='+ ${BASH_SOURCE##*/}:${LINENO}: ' bash -x "$here/../../08-functions/PW8/table-main.sh" 3 2

echo "=== bash -n on a broken copy (done removed)"
tmp=$(mktemp)
grep -v 'done' "$here/../../08-functions/PW8/table-main.sh" > "$tmp"
bash -n "$tmp" || echo "^ syntax error found, nothing was run"
rm -f "$tmp"

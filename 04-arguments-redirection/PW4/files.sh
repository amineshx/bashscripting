#!/bin/bash
# PW4 – 3: files.sh ACTION FILE...  (shift separates action from files)
if [[ $# -lt 2 ]]; then
    echo "Usage: $(basename "$0") ACTION FILE..." >&2
    exit 1
fi
action="$1"
shift                             # "$@" now = only the files
echo "Action: $action  ($# files)"
for file in "$@"; do
    echo "  $action -> $file"
done

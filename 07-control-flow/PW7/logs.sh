#!/bin/bash
# PW7 – 5: line count of every *.log in a folder; safe with no match and spaces.
# Usage: ./logs.sh [DIR]     (no DIR = a demo folder)
if [[ $# -ge 1 ]]; then
    dir=$1
else
    dir=$(mktemp -d)
    printf 'a\nb\n' > "$dir/app.log"
    printf 'x\n'    > "$dir/my server.log"
fi
[[ -d $dir ]] || { echo "Not a directory: $dir" >&2; exit 1; }

shopt -s nullglob                       # no match -> zero loops
files=("$dir"/*.log)
if (( ${#files[@]} == 0 )); then
    echo "No .log files in $dir"; exit 0
fi
for f in "${files[@]}"; do              # quoted: spaces are fine
    printf '%5d  %s\n' "$(wc -l < "$f")" "${f##*/}"
done

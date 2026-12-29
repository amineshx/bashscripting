#!/bin/bash
# PW9 – 3: temp dir removed by trap EXIT, after an error AND after Ctrl+C.
#   ./cleanup.sh          -> fails on purpose, cleanup runs
#   ./cleanup.sh wait     -> press Ctrl+C during the sleep, cleanup runs
set -euo pipefail

work_dir=$(mktemp -d)
echo "Created $work_dir"

cleanup() {
    rm -rf "$work_dir"
    echo "Cleanup: removed $work_dir (exists now? $([[ -e $work_dir ]] && echo yes || echo no))"
}
trap cleanup EXIT
trap 'echo " Interrupted" >&2; exit 130' INT

touch "$work_dir/data.txt"
if [[ ${1:-} == wait ]]; then
    echo "Sleeping 30 s: press Ctrl+C"
    sleep 30
fi
cat "$work_dir/missing.txt"        # error -> set -e stops -> EXIT trap
echo "not reached"

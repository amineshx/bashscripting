#!/bin/bash
# PW9 – 4: PW7 logs.sh with -v and -o FILE added via getopts.
# Usage: ./options.sh [-v] [-o FILE] [DIR]
set -euo pipefail

verbose=false
output=""            # empty = the screen
usage() { echo "Usage: $(basename "$0") [-v] [-o FILE] [DIR]" >&2; exit 1; }
log()   { $verbose && echo "[$(date +%T)] $*" >&2 || true; }

while getopts ":vo:h" opt; do
    case $opt in
        v) verbose=true ;;
        o) output=$OPTARG ;;
        :) echo "-$OPTARG needs a value" >&2; usage ;;
        *) usage ;;
    esac
done
shift $((OPTIND - 1))

dir=${1:-.}
[[ -d $dir ]] || { echo "Not a directory: $dir" >&2; exit 1; }
log "Scanning $dir"

shopt -s nullglob
files=("$dir"/*.log)
log "Found ${#files[@]} file(s)"
# Do NOT default to "> /dev/stdout": if stdout is a file, that reopens and
# EMPTIES it. Redirect only when -o was given.
[[ -n $output ]] && exec > "$output"
for f in "${files[@]}"; do
    printf '%5d  %s\n' "$(wc -l < "$f")" "${f##*/}"
done
log "Written to ${output:-stdout}"

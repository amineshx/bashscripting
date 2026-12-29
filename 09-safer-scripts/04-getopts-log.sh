#!/bin/bash
# =============================================================================
# 04-getopts-log.sh  —  Slide 64: options with getopts, and a log function
# =============================================================================
#
#   while getopts ":vo:h" opt; do ... done
#       v     a flag (no value)
#       o:    takes a value -> in $OPTARG
#       :     (leading) = silent mode: YOU print the errors
#              opt=":"  -> option needs a value (its name is in $OPTARG)
#              opt="?"  -> unknown option     (its name is in $OPTARG)
#   shift $((OPTIND - 1))   drop the options: "$@" = the remaining arguments
#
#  getopts only knows SHORT options (-v). For --verbose, use a while/case
#  loop with shift (like 11-real-scripts/bulk-rename.sh).
#  -vo out.txt  and  -v -o out.txt  both work.
#
#  log(): timestamp + message to STDERR, so the real output stays clean.
#  SECONDS = seconds since the script started.
#
# Try:  ./04-getopts-log.sh -v -o /tmp/out.txt a b     ./04-getopts-log.sh -o     ./04-getopts-log.sh -x
# =============================================================================
set -euo pipefail

verbose=false
output=""

usage() {
    echo "Usage: $(basename "$0") [-v] [-o FILE] [ARG...]" >&2
    exit 1
}

log() {
    printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*" >&2
}

while getopts ":vo:h" opt; do
    case "$opt" in
        v) verbose=true ;;
        o) output="$OPTARG" ;;
        h) usage ;;
        :) echo "-$OPTARG needs a value" >&2
           usage ;;
        *) echo "Unknown option: -$OPTARG" >&2
           usage ;;
    esac
done
shift $((OPTIND - 1))

log "Starting (verbose=$verbose, output=${output:-stdout}, $# args)"
$verbose && log "Arguments: $*"

if (( $# == 0 )); then
    result="(no arguments)"
else
    result=$(printf 'item: %s\n' "$@")
fi
if [[ -n $output ]]; then
    echo "$result" > "$output"
    log "Wrote $output"
else
    echo "$result"
fi
sleep 1
log "Done in ${SECONDS} seconds"

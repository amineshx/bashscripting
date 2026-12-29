#!/bin/bash
# =============================================================================
# timer.sh — a countdown timer, e.g. for a 25-minute work session
# =============================================================================
#
# USAGE
#   ./timer.sh DURATION [MESSAGE]
#
#   DURATION   90 (seconds), 90s, 25m, 1h, or 1m30s
#
# EXAMPLES
#   ./timer.sh 10
#   ./timer.sh 25m "Take a break"
#
# CONCEPTS USED
#   parse "1m30s" with a regex + BASH_REMATCH (06) · C-style countdown (07)
#   printf '\r' to redraw one line, %02d (01) · trap INT for Ctrl+C (09)
#   notify-send only if it exists: command -v (07)
# =============================================================================
set -euo pipefail

usage() {
    echo "Usage: $(basename "$0") DURATION [MESSAGE]   (90, 90s, 25m, 1h, 1m30s)" >&2
    exit 1
}

to_seconds() {                   # "1h2m3s" | "90" -> seconds
    local re='^(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s?)?$'
    [[ -n $1 && $1 =~ $re ]] || return 1
    echo $(( ${BASH_REMATCH[2]:-0} * 3600 + ${BASH_REMATCH[4]:-0} * 60 + ${BASH_REMATCH[6]:-0} ))
}

(( $# >= 1 )) || usage
total=$(to_seconds "$1") || usage
(( total > 0 )) || usage
message=${2:-Time is up!}

trap 'printf "\nStopped.\n"; exit 130' INT

for (( left = total; left > 0; left-- )); do
    printf '\r%02d:%02d:%02d left ' $(( left / 3600 )) $(( left % 3600 / 60 )) $(( left % 60 ))
    sleep 1
done
printf '\r%s            \n' "$message"
printf '\a'                                          # terminal bell
if command -v notify-send > /dev/null; then
    notify-send "timer.sh" "$message" 2>/dev/null || true
fi

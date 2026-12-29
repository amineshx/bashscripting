#!/bin/bash
# =============================================================================
# guess-number.sh — guess the number between 1 and MAX
# =============================================================================
#
# USAGE
#   ./guess-number.sh [MAX]        MAX defaults to 100
#
# EXAMPLES
#   ./guess-number.sh
#   ./guess-number.sh 10
#
# CONCEPTS USED
#   $RANDOM and $(( )) (02) · while loop + break (07) · read -r (02)
#   validate input with =~ before using it in (( )) (06)
#   if / elif / else (07) · counting tries, $SECONDS (07)
# =============================================================================
set -euo pipefail

max=${1:-100}
if [[ ! $max =~ ^[0-9]+$ ]] || (( max < 2 )); then
    echo "Usage: $(basename "$0") [MAX]   (MAX is a whole number >= 2)" >&2
    exit 1
fi

secret=$(( RANDOM % max + 1 ))       # RANDOM: 0..32767, so 1..max
tries=0

echo "I picked a number between 1 and $max. Ctrl+D to give up."
while true; do
    if ! read -rp "Your guess: " guess; then     # Ctrl+D / end of input
        echo
        echo "Giving up? It was $secret."
        exit 1
    fi
    if [[ ! $guess =~ ^[0-9]+$ ]]; then
        echo "Type a whole number."
        continue                                 # does not count as a try
    fi
    tries=$((tries + 1))
    if (( guess < secret )); then
        echo "Higher"
    elif (( guess > secret )); then
        echo "Lower"
    else
        echo "Yes! $secret in $tries tries and ${SECONDS}s."
        break
    fi
done

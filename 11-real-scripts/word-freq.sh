#!/bin/bash
# =============================================================================
# word-freq.sh — the most frequent words in a text
# =============================================================================
#
# USAGE
#   ./word-freq.sh [-n TOP] [-m MINLEN] [FILE...]
#
#   FILE...    text files; none = read from stdin (a pipe or the keyboard)
#   -n TOP     how many words to show (default 10)
#   -m MINLEN  ignore words shorter than this (default 3: skips "a", "of"…)
#
# EXAMPLES
#   ./word-freq.sh ../README.md
#   man bash | ./word-freq.sh -n 5 -m 6
#
# CONCEPTS USED
#   cat "$@" or stdin (04) · tr to split into words (04)
#   grep -E to keep words (06) · associative array + ${#w} length (05, 03)
#   getopts (09) · printf with a simple bar chart (01)
# =============================================================================
set -euo pipefail

top=10
minlen=3

usage() { echo "Usage: $(basename "$0") [-n TOP] [-m MINLEN] [FILE...]" >&2; exit 1; }

while getopts ":n:m:h" opt; do
    case $opt in
        n) top=$OPTARG ;;
        m) minlen=$OPTARG ;;
        *) usage ;;
    esac
done
shift $((OPTIND - 1))
[[ $top =~ ^[0-9]+$ && $minlen =~ ^[0-9]+$ ]] || usage
for f in "$@"; do
    [[ -r $f ]] || { echo "Cannot read: $f" >&2; exit 1; }
done

declare -A count=()
total=0
while IFS= read -r word; do
    (( ${#word} >= minlen )) || continue
    count[$word]=$(( ${count[$word]:-0} + 1 ))
    total=$((total + 1))
done < <(cat -- "$@" | tr '[:upper:]' '[:lower:]' | tr -cs '[:alpha:]' '\n' | grep -E '^[a-z]+$' || true)

(( total > 0 )) || { echo "No words found."; exit 0; }
echo "$total words, ${#count[@]} different (min length $minlen)"

max=0
results=$(for w in "${!count[@]}"; do echo "${count[$w]} $w"; done | sort -k1,1nr -k2 | head -n "$top")
while read -r n w; do (( n > max )) && max=$n; done <<< "$results"
while read -r n w; do
    bar=$(printf '%*s' $(( n * 30 / max )) '' | tr ' ' '#')
    printf '%-15s %5d  %s\n' "$w" "$n" "$bar"
done <<< "$results"

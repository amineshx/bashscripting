#!/bin/bash
# =============================================================================
# 03-assoc-arrays.sh  —  Slide 35: associative arrays (text keys)
# =============================================================================
#
#   declare -A ports=( [http]=80 [ssh]=22 )   create (Bash 4+)
#   ports[postgres]=5432                     add / change one key
#   "${ports[ssh]}"                          value of a key
#   "${!ports[@]}"                           all KEYS
#   "${ports[@]}"                            all VALUES
#   [[ -v ports[ssh] ]]                      does the key exist?
#   unset 'ports[ssh]'                       remove a key
#   declare -p ports                         debug: show the whole variable
#
#  declare -A is REQUIRED. Without it bash makes an INDEXED array, every
#  text key is read as the number 0, and each one overwrites index 0.
#  Keys come back in NO fixed order: sort them if order matters.
#
#  USE it for lookups: service -> port, user -> shell, ext -> count.
# =============================================================================

declare -A ports=(
    [http]=80
    [https]=443
    [ssh]=22
)
ports[postgres]=5432

echo "SSH uses ${ports[ssh]}"
for s in "${!ports[@]}"; do
    echo "$s -> ${ports[$s]}"
done

echo "--- sorted by key"
for s in $(printf '%s\n' "${!ports[@]}" | sort); do   # keys have no spaces here
    printf '%-10s %5d\n' "$s" "${ports[$s]}"
done

echo "--- does a key exist?"
[[ -v ports[ssh] ]] && echo "ssh is in the list"
[[ -v ports[ftp] ]] || echo "ftp is not in the list"

echo "--- debug"
declare -p ports

echo "--- the mistake: forgetting declare -A"
unset wrong
wrong[http]=80          # wrong is now an INDEXED array: http -> 0
wrong[ssh]=22           # ssh -> 0 too: overwrites!
declare -p wrong        # declare -a wrong=([0]="22")

echo "--- counting with an associative array"
declare -A count=()
for f in a.txt b.jpg c.txt d.png e.txt; do
    ext=${f##*.}
    count[$ext]=$(( ${count[$ext]:-0} + 1 ))
done
for ext in "${!count[@]}"; do echo "$ext: ${count[$ext]}"; done

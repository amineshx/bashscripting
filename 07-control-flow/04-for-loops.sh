#!/bin/bash
# =============================================================================
# 04-for-loops.sh  —  Slide 52: for loops
# =============================================================================
#
#   for x in a b c; do ...; done            a fixed list
#   for f in dir/*.txt; do ...; done        files: use a GLOB
#   for x in "${arr[@]}"; do ...; done      an array
#   for i in {1..3}; do ...; done           a range (fixed numbers only!)
#   for (( i = n; i > 0; i-- )); do ...     C-style: when bounds are variables
#
#  NEVER  for f in $(ls)  : names with spaces are split into pieces.
#  shopt -s nullglob : a glob that matches nothing gives ZERO items
#  (otherwise the loop runs once with the literal text "dir/*.txt").
#  {1..$n} does NOT work: braces expand before variables. Use C-style.
# =============================================================================

for user in amine sam kim; do
    echo "Home for $user"
done

dir=$(mktemp -d)
mkdir "$dir/reports"
touch "$dir/reports/jan.txt" "$dir/reports/annual report.txt"

echo "--- files with a glob (spaces are fine)"
for file in "$dir"/reports/*.txt; do
    echo "Processing: ${file##*/}"
done

echo "--- the \$(ls) bug"
for file in $(ls "$dir/reports"); do
    echo "Processing: $file"          # 'annual' and 'report.txt' separately
done

echo "--- no match, without and with nullglob"
for f in "$dir"/*.csv; do echo "got: ${f##*/}"; done   # got: *.csv  !
shopt -s nullglob
for f in "$dir"/*.csv; do echo "got: ${f##*/}"; done   # nothing
shopt -u nullglob

echo "--- ranges and C-style"
for i in {1..3}; do echo "N $i"; done
for i in {0..10..5}; do echo "step $i"; done
count=3
for (( i = count; i > 0; i-- )); do
    echo "$i..."
done
rm -rf "$dir"

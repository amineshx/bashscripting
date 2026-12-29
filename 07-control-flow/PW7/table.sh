#!/bin/bash
# PW7 – 4: multiplication table of N ($1), C-style loop.
if [[ ! ${1:-} =~ ^[0-9]+$ ]]; then
    echo "Usage: $(basename "$0") N" >&2; exit 1
fi
n=$1
for (( i = 1; i <= 10; i++ )); do
    printf '%2d x %2d = %3d\n' "$n" "$i" $(( n * i ))
done

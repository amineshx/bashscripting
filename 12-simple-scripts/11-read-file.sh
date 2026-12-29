#!/bin/bash
# Print every line of a file with its number.
# Usage: ./11-read-file.sh [FILE]     (default: data/names.txt)
file=${1:-data/names.txt}
n=1
while read -r line; do
    echo "$n: $line"
    n=$((n + 1))
done < "$file"

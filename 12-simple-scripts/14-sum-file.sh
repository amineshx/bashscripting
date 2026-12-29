#!/bin/bash
# Add up all the numbers in a file (one per line).
file=${1:-data/numbers.txt}
total=0
while read -r number; do
    total=$((total + number))
done < "$file"
echo "Total: $total"

#!/bin/bash
# Greet every name in a file, and count them.
count=0
while read -r name; do
    echo "Welcome, $name!"
    count=$((count + 1))
done < data/names.txt
echo "$count people greeted"

#!/bin/bash
# Countdown from 5, one second each.
count=5
while (( count > 0 )); do
    echo "$count..."
    sleep 1
    count=$((count - 1))
done
echo "Go!"

#!/bin/bash
# PW5 – 1: an array of 4 hosts: first, last, count, then each with its index.
hosts=("web1" "web2" "db1" "cache1")
echo "First: ${hosts[0]}"
echo "Last : ${hosts[-1]}"
echo "Count: ${#hosts[@]}"
for i in "${!hosts[@]}"; do
    echo "  $i -> ${hosts[i]}"
done

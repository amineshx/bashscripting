#!/bin/bash
# PW5 – 3: associative array service -> port, test a key with -v.
declare -A ports=([http]=80 [https]=443 [ssh]=22 [postgres]=5432)
for s in "${!ports[@]}"; do echo "$s -> ${ports[$s]}"; done
for s in ssh ftp; do
    if [[ -v ports[$s] ]]; then
        echo "$s uses port ${ports[$s]}"
    else
        echo "$s is not in the list"
    fi
done

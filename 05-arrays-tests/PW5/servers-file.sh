#!/bin/bash
# PW5 – 2: read servers.txt into an array, add one, remove the 2nd, print indexes.
file="$(dirname "$0")/servers.txt"       # works from any folder
mapfile -t hosts < "$file"
echo "Read ${#hosts[@]}: ${hosts[*]}"
hosts+=("cache1")
unset 'hosts[1]'
echo "Now  : ${hosts[*]}"
echo "Indexes left: ${!hosts[*]}"        # 0 2 3 4  (gap at 1)

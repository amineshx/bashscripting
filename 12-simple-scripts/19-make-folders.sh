#!/bin/bash
# Create a folder for every name in a file (inside /tmp/classroom).
base=/tmp/classroom
mkdir -p "$base"
while read -r name; do
    mkdir -p "$base/$name"
    echo "Created $base/$name"
done < data/names.txt
ls "$base"

#!/bin/bash
# PW2 – exercise 5: reproduce the quoting bug, in a throw-away folder.
dir=$(mktemp -d)          # safe temporary folder
cd "$dir" || exit 1

f="my file.txt"
touch $f                  # unquoted -> split at the space -> touch my file.txt
echo "Unquoted created:"; ls -1
rm -f -- *                # empty the sandbox (only the sandbox!)

touch "$f"                # quoted -> one argument
echo "Quoted created:";   ls -1

# EXPLANATION: without quotes bash performs word splitting on the value,
# so "my file.txt" becomes TWO arguments: "my" and "file.txt".
cd / && rm -r "$dir"

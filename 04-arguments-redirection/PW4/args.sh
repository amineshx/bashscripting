#!/bin/bash
# PW4 – 1: script name, number of args, then each arg on its own line.
# Test:  ./args.sh "New York" Paris   -> 2 arguments, "New York" stays whole
echo "Script : $0"
echo "Count  : $#"
n=1
for arg in "$@"; do               # "$@" keeps "New York" together
    echo "  arg $n: $arg"
    n=$((n + 1))
done

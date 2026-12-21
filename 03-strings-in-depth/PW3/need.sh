#!/bin/bash
# PW3 – 7: stop with a clear message when $1 is missing.
# Try:  ./need.sh            -> error + exit code 1
#       ./need.sh notes.txt  -> works
file="${1:?Usage: $0 FILE  (a file name is required)}"
echo "Working on: $file"

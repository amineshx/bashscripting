#!/bin/bash
# PW1 – exercise 3: print the bash version from inside a script.
# From the terminal you would type:   bash --version   or   echo "$BASH_VERSION"

echo "Full version : $BASH_VERSION"

# BASH_VERSINFO is an ARRAY that bash fills for you:
#   [0]=major  [1]=minor  [2]=patch
echo "Major version: ${BASH_VERSINFO[0]}"

# A real use: refuse to run on a too-old bash (e.g. macOS /bin/bash 3.2).
# (if / -lt are covered in block 04/05; read it as "if major < 4")
if (( BASH_VERSINFO[0] < 4 )); then
    echo "Warning: this course needs Bash 4+ for some features." >&2
fi

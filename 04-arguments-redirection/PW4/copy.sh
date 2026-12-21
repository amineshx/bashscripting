#!/bin/bash
# PW4 – 2: exactly 2 arguments, else usage on stderr + exit 1.
# Check:  ./copy.sh ; echo $?    -> 1
#         ./copy.sh a b ; echo $? -> 0 if copy worked
if [[ $# -ne 2 ]]; then
    echo "Usage: $(basename "$0") SRC DEST" >&2
    exit 1
fi
cp -- "$1" "$2"                   # cp's own exit code becomes the script's

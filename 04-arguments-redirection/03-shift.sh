#!/bin/bash
# =============================================================================
# 03-shift.sh  —  Slide 27: shift
# =============================================================================
#
#   shift     drops $1: old $2 becomes $1, $3 becomes $2..., and $# goes down by 1
#   shift 2   drops the first TWO arguments
#
#  USE IT when the first argument(s) have a special meaning (an ACTION, an
#  option) and the rest is a list (files): save $1, shift, then "$@" is the list.
#
# Try:  ./03-shift.sh backup a.txt "my file.txt"
# =============================================================================

echo "Before shift: \$#=$# \$1=$1"

action="$1"         # keep the action BEFORE it disappears
shift               # now "$@" = only the files

echo "After  shift: \$#=$# \$1=$1"
echo "Action: $action"
for file in "$@"; do          # "$@" -> "my file.txt" stays one item
    echo "File: $file"
done

# Watch $1 move through every argument with a while loop:
# (while + (( )) are block 05; read it as "while there are arguments left")
echo "--- consuming all arguments ---"
while (( $# > 0 )); do
    echo "Processing '$1' ($# left)"
    shift
done

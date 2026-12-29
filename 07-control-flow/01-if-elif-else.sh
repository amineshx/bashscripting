#!/bin/bash
# =============================================================================
# 01-if-elif-else.sh  —  Slide 49: if, elif, else
# =============================================================================
#
#   if [[ condition ]]; then
#       commands
#   elif [[ other ]]; then
#       commands
#   else
#       commands
#   fi                      <- "if" backwards
#
#  Bash checks from TOP to BOTTOM and runs the FIRST branch that is true.
#  "then" must be on the same line after ";" or on the next line.
#  Keep nesting to one or two levels: use elif, or exit early (a "guard").
#
# Try:  echo -7 | ./01-if-elif-else.sh
# =============================================================================

read -rp "Enter a number: " num

if [[ ! $num =~ ^-?[0-9]+$ ]]; then     # guard first: refuse bad input
    echo "Not a whole number: $num" >&2
    exit 1
fi

if (( num > 0 )); then
    echo "Positive"
elif (( num < 0 )); then
    echo "Negative"
else
    echo "Zero"
fi

# Order matters: the first true branch wins.
if (( num > 0 )); then echo "> 0"
elif (( num > 100 )); then echo "never reached: > 100 is also > 0"
fi

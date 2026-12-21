#!/bin/bash
# =============================================================================
# 01-args.sh  —  Slide 25: passing arguments to a script
# =============================================================================
#
#   $0        the script name, exactly as you typed it (./01-args.sh)
#   $1 … $9   first … ninth argument
#   ${10}     10th and up NEED braces: $10 means "$1 followed by 0"
#   $#        how many arguments were passed
#   "$@"      all arguments, each kept SEPARATE (see 02-show-args.sh)
#
#  An argument that contains spaces must be QUOTED by the caller:
#     ./01-args.sh "New York" Paris     -> 2 arguments
#     ./01-args.sh New York Paris       -> 3 arguments
#  An argument you didn't pass ($3 when you gave 2) is simply EMPTY.
#
# Try:
#   ./01-args.sh dog cat bird
#   ./01-args.sh "New York" Paris
#   ./01-args.sh a b c d e f g h i j k
# =============================================================================

echo "Script name: $0"
echo "First:  $1"
echo "Second: $2"
echo "Third:  ${3:-<not given>}"    # default value when missing (chapter 03)
echo "Count:  $#"

# The $10 trap: with 11 arguments a..k
echo "\$10   = $10   <- WRONG: that's \$1 + '0'"
echo "\${10} = ${10}"

#!/bin/bash
# =============================================================================
# 02-show-args.sh  —  Slide 26: "$@" keeps your arguments intact
# =============================================================================
#
#   "$@"   -> "$1" "$2" "$3"   each argument stays ONE word.        USE: loops,
#                                                                    passing args on
#   $*     -> $1 $2 $3 unquoted: split at spaces + globbed.          USE: never
#   $@     -> same as $* when unquoted.                              USE: never
#   "$*"   -> "$1 $2 $3"  ONE single string joined with spaces
#            (first char of IFS).                                    USE: messages/logs
#
#  printf repeats its format once per argument, so each [ ] shows exactly
#  ONE word that bash passed.
#
# Try:  ./02-show-args.sh "my file.txt" notes.txt
# =============================================================================

echo 'Using "$@":'
printf '  [%s]\n' "$@"      # [my file.txt] [notes.txt]

echo 'Using $*:'
printf '  [%s]\n' $*        # [my] [file.txt] [notes.txt]   <- broken

echo 'Using "$*":'
printf '  [%s]\n' "$*"      # [my file.txt notes.txt]       <- one string

# Real use of "$*": a log message
echo "You called me with: $*"

# Real use of "$@": forwarding ALL args, untouched, to another command.
# Here: ls -l receives exactly what the user gave us.
# ls -l -- "$@"

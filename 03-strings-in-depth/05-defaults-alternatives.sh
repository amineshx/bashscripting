#!/bin/bash
# =============================================================================
# 05-defaults-alternatives.sh  —  Slide 21: defaults, assignment, alternatives,
#                                  required values
# =============================================================================
#
#               v UNSET           v="" (EMPTY)       v="Amine"
#  ${v:-def}    def               def                Amine     use default
#  ${v-def}     def               (empty)            Amine     default only if UNSET
#  ${v:=def}    def, AND v=def    def, AND v=def     Amine     use + SAVE default
#  ${v:+alt}    (empty)           (empty)            alt       alt only if v HAS a value
#  ${v:?msg}    error, stops      error, stops       Amine     REQUIRED value
#
#  The COLON means "unset OR empty". Without it, only "never set" counts.
#
#  WHEN TO USE WHICH?
#   :-   default value you don't need to keep       port="${PORT:-8080}"
#   -    when an EMPTY value is a valid choice       sep="${SEP-,}"  (SEP="" = no separator)
#   :=   set the variable once, reuse it later      : "${LOG_DIR:=/var/log/myapp}"
#        (":" is a do-nothing command: the line only does the assignment)
#        Doesn't work on $1 $2 (positional params can't be assigned this way)
#   :+   optional flags                             opts="${verbose:+--verbose}"
#   :?   mandatory argument/config -> clear error   file="${1:?Usage: $0 FILE}"
#        prints "line N: 1: Usage: ..." on stderr and EXITS non-zero.
# =============================================================================

# Helper: print the 5 expansions for the current value of v.
show() {
    printf '%-10s :- [%s]   - [%s]   :+ [%s]\n' "$1" "${v:-def}" "${v-def}" "${v:+alt}"
}

unset v;   show "unset"
v="";      show "empty"
v="Amine"; show "Amine"

echo "--- := saves the default ---"
unset color
echo "first : ${color:=blue}"   # blue, and now color=blue
echo "after : $color"           # blue

: "${LOG_DIR:=/tmp/myapp-logs}" # assignment only, nothing printed
echo "LOG_DIR = $LOG_DIR"

echo "--- :+ for optional flags ---"
verbose=""
echo "ls ${verbose:+--verbose} file"   # ls  file
verbose=1
echo "ls ${verbose:+--verbose} file"   # ls --verbose file

echo "--- :? for required values ---"
unset token
# In a ( subshell ) so the error stops only the subshell, not this demo.
( : "${token:?token is required, export token=...}" ) 2>&1
echo "exit code of that subshell: $?"   # non-zero
echo "(in a real script the whole script would have stopped there)"

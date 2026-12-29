#!/bin/bash
# =============================================================================
# 01-define-call.sh  —  Slide 56: defining and calling functions
# =============================================================================
#
#   name() {            define (the "function" keyword is optional, skip it)
#       commands
#   }
#   name arg1 "arg 2"   call it LIKE A COMMAND: no ( ), no commas
#
#  Inside a function $1, $2, $#, "$@" are the FUNCTION's arguments, not the
#  script's. ($0 stays the script name; FUNCNAME[0] is the function name.)
#  Define it BEFORE you call it: bash reads the file top to bottom.
#
#  Common layout: all functions first, then a main function, and the LAST
#  line is   main "$@"   (passes the script's arguments on to main).
#
#  USE a function as soon as you copy-paste the same lines twice.
# =============================================================================

greet() {
    echo "Hello, $1 ($# args)"
}

backup_files() {
    for file in "$@"; do
        echo "Backing up $file"
    done
}

whoami_fn() {
    echo "I am ${FUNCNAME[0]}, called from ${FUNCNAME[1]}, in $0"
}

main() {
    greet "Amine Shx"
    greet Amine Shx
    backup_files notes.txt "annual report.pdf"
    whoami_fn
    echo "Script arguments: $# -> $*"
}

main "$@"

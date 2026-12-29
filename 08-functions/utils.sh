#!/bin/bash
# =============================================================================
# utils.sh  —  Slide 59: a function library. LOAD it with source, do not run.
# =============================================================================
#
#   source file   (or  . file)  runs the file in the CURRENT shell, so its
#   functions and variables become yours. ./file would run it in a NEW shell
#   and everything would be lost when it ends.
#
#   Load it relative to the script, not to where you are:
#     source "$(dirname "$0")/utils.sh"
#
#  A library only DEFINES things: no commands at top level, no exit.
# =============================================================================

is_number() {
    [[ $1 =~ ^[0-9]+$ ]]
}

to_lower() {
    echo "${1,,}"
}

die() {          # die MESSAGE : print to stderr and stop the script
    echo "Error: $*" >&2
    exit 1
}

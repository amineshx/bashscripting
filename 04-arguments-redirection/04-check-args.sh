#!/bin/bash
# =============================================================================
# 04-check-args.sh  —  Slide 27: checking what you received (copy.sh)
# =============================================================================
#
#  Wrong arguments?
#    1) print a USAGE message on STDERR  (>&2)  -> doesn't pollute real output
#    2) EXIT with a NON-ZERO code (exit 1)      -> the caller knows it failed
#
#  $(basename "$0")  shows "copy.sh" instead of "./path/to/copy.sh"
#  cp -- "$1" "$2"   "--" = end of options: a file named "-rf" is treated as
#                    a FILE, not as options for cp.
#  $?                exit code of the LAST command: 0 = success, else error.
#
# Try:
#   ./04-check-args.sh ; echo "exit code: $?"           -> usage, 1
#   ./04-check-args.sh /etc/hostname /tmp/copy.txt      -> copies
# =============================================================================

if [[ $# -ne 2 ]]; then            # -ne = "not equal" (numbers)
    echo "Usage: $(basename "$0") SRC DEST" >&2
    exit 1
fi

cp -- "$1" "$2"
echo "Copied '$1' to '$2'"

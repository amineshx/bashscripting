#!/bin/bash
# =============================================================================
# 02-two-ways-to-run.sh  —  Slide 5: two ways to run a script + bash version
# =============================================================================
#
#   WAY 1:  ./script.sh
#     - needs the execute permission (chmod +x script.sh)
#     - the kernel reads the shebang and runs that interpreter
#     USE IT: for scripts you keep and share (they look like real commands)
#
#   WAY 2:  bash script.sh
#     - NO execute permission needed
#     - the shebang is IGNORED (it's just a comment for bash)
#     USE IT: for a quick test, or when you can't chmod (e.g. a USB stick)
#
# ---------------------------------------------------------------------------
# The two errors EVERYONE meets
# ---------------------------------------------------------------------------
#   $ ./hello.sh
#   bash: ./hello.sh: Permission denied     <- you forgot chmod +x
#
#   $ hello.sh
#   bash: hello.sh: command not found       <- you forgot the ./
#
# Why the second one? Without a "/" in the name, bash only searches the
# folders listed in $PATH. The current folder (.) is NOT in $PATH on purpose:
# otherwise a malicious file called "ls" in a folder could run instead of
# the real ls.
#
# Some features in this course (e.g. ${var,,}, associative arrays) need
# Bash 4 or newer, so it's useful to know your version.
# =============================================================================

# $BASH_VERSION is a variable bash sets automatically. Example: 5.2.37(1)-release
echo "Running with Bash $BASH_VERSION"

# Print the folders bash searches for commands, one per line.
# ${PATH//:/$'\n'} replaces every ":" with a new line (string ops: chapter 03)
echo "Bash looks for commands in these folders (\$PATH):"
echo "${PATH//:/$'\n'}"

# $0 is the name used to start this script. Compare the output of:
#   ./02-two-ways-to-run.sh      -> $0 = ./02-two-ways-to-run.sh
#   bash 02-two-ways-to-run.sh   -> $0 = 02-two-ways-to-run.sh
echo "You started me as: $0"

#!/bin/bash
# =============================================================================
# 03-command-as-condition.sh  —  Slide 51: any command can be a condition
# =============================================================================
#
#  "if" RUNS a command and checks its exit status. [[ ]] is just one command
#  among others. So:
#     if grep -q "^$user:" /etc/passwd; then ...
#     if ! command -v rsync > /dev/null; then ...
#  PREFER  "if cmd; then"  to running cmd and testing $? on the next line.
#
#  a && b || c   looks like if/else, but c ALSO runs when b FAILS.
#  Use it only when b cannot fail (echo, a variable assignment).
# =============================================================================

user=root
if grep -q "^${user}:" /etc/passwd; then
    echo "User $user exists"
fi

for tool in bash rsync some-missing-tool; do
    if ! command -v "$tool" > /dev/null; then
        echo "Install $tool first" >&2
    else
        echo "$tool is at $(command -v "$tool")"
    fi
done

echo "--- shortcut"
[[ -d /etc ]] && echo "yes" || echo "no"

echo "--- the trap: the middle command fails"
[[ -d /etc ]] && cp /etc/hostname /root/ 2>&1 \
    || echo "/etc is missing   <- WRONG message: /etc exists, cp failed"

echo "--- the fix: a real if"
if [[ -d /etc ]]; then
    cp /etc/hostname /root/ 2>/dev/null || echo "copy failed"
else
    echo "/etc is missing"
fi

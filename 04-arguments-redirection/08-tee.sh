#!/bin/bash
# =============================================================================
# 08-tee.sh  —  Slide 31: tee, see it AND save it
# =============================================================================
#
#   cmd | tee file      shows the output on screen AND writes it to file
#   cmd | tee -a file   -a = APPEND instead of replace
#   cmd 2>&1 | tee f    also capture errors (tee only receives stdout)
#
#  USE: long jobs you want to watch AND keep a log of (installs, builds).
#
#  THE SUDO TRAP
#    sudo echo "level=debug" > /etc/app.conf      -> Permission denied
#    sudo only applies to ECHO. The ">" is done by YOUR shell, as YOU,
#    before sudo even starts.
#
#    Fix: make a program running as root do the WRITING:
#    echo "level=debug" | sudo tee /etc/app.conf            (replace)
#    echo "max=50"      | sudo tee -a /etc/app.conf >/dev/null  (append, silent)
#    "> /dev/null" hides the copy tee prints on the screen.
#
#  This demo writes into /tmp, so no sudo is needed.
# =============================================================================

log=$(mktemp)

echo "=== tee: on screen and in the file ==="
ls /etc/hostname /nope 2>&1 | tee "$log"
echo "--- file content:"
cat "$log"

echo "=== tee -a appends ==="
echo "second run" | tee -a "$log" > /dev/null   # silent append
cat "$log"

echo "=== tee to several files at once ==="
echo "same text" | tee "$log.1" "$log.2" > /dev/null
cat "$log.1" "$log.2"

echo "=== the sudo trap, shown safely ==="
# A root-only file we are not allowed to write as a normal user:
# Guard: only try when /etc is NOT writable (i.e. we're not root),
# so this demo can never create a real file in /etc.
if [[ -w /etc ]]; then
    echo "(you are root: skipping the demo so nothing is written to /etc)"
else
    echo "test" > /etc/app-demo.conf || echo "^ the shell itself (as $USER) can't write there"
fi
echo "Fix: echo 'level=debug' | sudo tee /etc/app.conf"

rm -f "$log" "$log.1" "$log.2"

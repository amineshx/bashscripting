#!/bin/bash
# =============================================================================
# 03-trap-mktemp.sh  —  Slide 63: clean up with trap and mktemp
# =============================================================================
#
#   mktemp            create a unique empty FILE in /tmp, print its name
#   mktemp -d         same, a DIRECTORY
#   trap FUNC EXIT    run FUNC whenever the script ends: success, error
#                     (set -e), exit, Ctrl+C, kill. Nothing runs on kill -9.
#   trap 'echo Interrupted >&2; exit 130' INT   extra action on Ctrl+C
#
#  Never hard-code /tmp/myfile: two runs at once would share it, and another
#  user could create it first.
#
#  This script FAILS on purpose (ls on a missing file) to show that the
#  cleanup still runs.
# =============================================================================
set -euo pipefail

tmp_file=$(mktemp)
work_dir=$(mktemp -d)
echo "Created $tmp_file and $work_dir"

cleanup() {
    rm -rf "$tmp_file" "$work_dir"
    echo "Removed temp files"
}
trap cleanup EXIT
trap 'echo "Interrupted" >&2; exit 130' INT     # exit -> EXIT trap runs too

echo "some data" > "$tmp_file"
ls /etc/missing-config
echo "This line does not run"

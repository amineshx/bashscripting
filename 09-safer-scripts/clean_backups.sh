#!/bin/bash
# =============================================================================
# clean_backups.sh  —  Slide 66: what ShellCheck finds (DO NOT RUN the bad line)
# =============================================================================
#
#  shellcheck script.sh   finds the bugs bash will not tell you about.
#  Install: sudo apt install shellcheck   (or paste the script on shellcheck.net)
#
#  The WRONG version (commented out, it is dangerous):
#     backup_dir=$1
#     rm -rf $backup_dir/*
#  ShellCheck says:
#     SC2115: Use "${var:?}" to ensure this never expands to /* .
#     SC2086: Double quote to prevent globbing and word splitting.
#  With no argument, backup_dir is empty and the command becomes  rm -rf /*
#
#  The RIGHT version is below: ${var:?} stops the script if var is empty.
#  This demo prints the command instead of running it (echo).
# =============================================================================
set -euo pipefail

backup_dir=${1:-}
echo rm -rf "${backup_dir:?give a backup folder}"/*

#!/bin/bash
# =============================================================================
# 05-streams.sh  —  Slide 28: every command has three streams
# =============================================================================
#
#   descriptor  name     default     used for
#   0           stdin    keyboard    input the command reads
#   1           stdout   terminal    normal output
#   2           stderr   terminal    error messages
#
#  stdout and stderr both appear on the screen, so they LOOK the same,
#  but they are separate: you can send each one somewhere else.
#
#  In YOUR scripts: errors go to stderr  ->  echo "Error: ..." >&2
#  WHY? If someone runs  ./script > result.txt  the result file stays clean
#  and the error is still visible on screen.
# =============================================================================

echo "--- one existing file, one missing: one line on each stream ---"
ls /etc/hostname /nope

echo "--- hide stdout (1>/dev/null): only the ERROR stays visible ---"
ls /etc/hostname /nope 1>/dev/null

echo "--- hide stderr (2>/dev/null): only the NORMAL output stays ---"
ls /etc/hostname /nope 2>/dev/null

echo "--- our own messages on the right stream ---"
echo "This is normal output"            # stdout (1)
echo "Error: something went wrong" >&2  # stderr (2)   >&2 = 1>&2
# Run:  ./05-streams.sh 2>/dev/null   -> all errors disappear
#       ./05-streams.sh >/dev/null    -> only errors remain

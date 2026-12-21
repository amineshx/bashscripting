#!/bin/bash
# =============================================================================
# 07-comments.sh  —  Slide 15: comments explain WHY, not WHAT
# =============================================================================
#
#  # text          from # to the end of the line is a comment
#  "#4"  file#1    # INSIDE quotes or in the MIDDLE of a word is NOT a comment
#  # rm -f old.txt disable a line while testing
#
# GOOD places for comments: the top of the script (what it does, how to run
# it), unusual commands, workarounds, magic numbers.
# Multi-line comment: start EVERY line with #  (like this block).
# =============================================================================

# Ask the user for their name
read -rp "Name? " name

echo "Hello, $name"         # an inline comment: needs a space before #
echo "Room #4 is free"      # the #4 is inside quotes -> printed
echo file#1                 # # in the middle of a word -> printed: file#1
echo file #1                # space before # -> comment starts -> prints: file

# Disabling a line while testing:
# rm -f old.txt

# --- Useless comment: repeats the code ----------------------------------------
# Set retries to 5
retries=5

# --- Useful comment: explains the reason --------------------------------------
# The API sometimes fails during deployments,
# so retry a few times before giving up.
retries=5
echo "retries=$retries"

# --- The "here-document comment" trick (and why it's risky) -------------------
# You may see this in old scripts (your 00.script.sh uses it):
: <<'COMMENT'
Everything here is ignored, because ":" is a command that does nothing
and the text is fed to it as input.
COMMENT
# The quotes around 'COMMENT' matter: WITHOUT them, bash still EXPANDS
# $(...) inside the "comment", so a $(rm file) in there would RUN.
# A # on each line is clearer and safer.

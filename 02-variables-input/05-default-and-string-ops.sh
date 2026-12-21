#!/bin/bash
# =============================================================================
# 05-default-and-string-ops.sh  —  Slide 13: defaults, string ops, readonly
# =============================================================================
# A quick tour. Every operation is explained in depth in ../03-strings-in-depth
#
#   ${#file}            length
#   ${file#backup-}     remove "backup-" from the START
#   ${file%.tar.gz}     remove ".tar.gz" from the END
#   ${file/2026/2027}   replace FIRST match   (// = replace ALL)
#   ${file:0:6}         6 chars starting at position 0
#   ${name,,}  ${name^^}  lowercase / uppercase       (Bash 4+)
#   ${x:-stranger}      value of x, or "stranger" if x is empty or unset
#
#   readonly v=3        constant: any later assignment is an ERROR
#   USE readonly for values that must never change (config, max retries),
#   so a typo later in the script can't silently overwrite them.
# =============================================================================

file="backup-2026-12-07.tar.gz"
name="Amine shx"

echo "${#file}"            # 24
echo "${file#backup-}"     # 2026-12-07.tar.gz
echo "${file%.tar.gz}"     # backup-2026-12-07
echo "${file/2026/2027}"   # backup-2027-12-07.tar.gz
echo "${file:0:6}"         # backup
echo "${name,,}"           # amine shx
echo "${name^^}"           # AMINE SHX

echo "Hello, ${x:-stranger}"     # x is unset -> stranger
x="Amine"
echo "Hello, ${x:-stranger}"     # Amine

# Typical real use: a default port that the user can override from outside:
#   PORT=3000 ./05-default-and-string-ops.sh
port="${PORT:-8080}"
echo "Server port: $port"

# --- readonly -----------------------------------------------------------------
readonly max_retries=3
echo "max_retries = $max_retries"
# The next line fails with: "max_retries: readonly variable"
# We run it in a ( subshell ) so the error doesn't stop anything important.
( max_retries=5 ) 2>&1 | sed 's/^/error shown: /'
echo "max_retries is still $max_retries"

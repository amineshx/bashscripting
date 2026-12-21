#!/bin/bash
# =============================================================================
# 01-length-substrings.sh  —  Slide 17: ${#s} and ${s:pos:len}
# =============================================================================
#
#  Index strip for name="Amine Shx":
#
#     A   m   i   n   e   ·   S   h   x
#     0   1   2   3   4   5   6   7   8     <- from the start (0-based)
#    -9  -8  -7  -6  -5  -4  -3  -2  -1     <- from the end
#
#  ${#name}        length (number of characters)
#  ${name:pos}     from position pos to the end
#  ${name:pos:len} len characters starting at pos
#  ${name: -3}     NEGATIVE position = count from the end. THE SPACE IS REQUIRED
#  ${name:2:-1}    NEGATIVE length = stop that many chars before the end (Bash 4.2+)
#
#  !! TRAP: ${name:-3} (no space) is NOT a substring: ":-" is the
#     DEFAULT VALUE operator ("use 3 if name is empty") -> whole name printed.
#     Write ${name: -3} or ${name:(-3)}.
#
#  WHEN TO USE: fixed-position data (dates "2026-12-07" -> ${d:0:4} = year),
#  first letter / initials, truncating long text, walking char by char.
#  WHEN NOT: when the position depends on a separator -> use # % (next file)
#  or IFS splitting (06-split-join.sh).
# =============================================================================

name="Amine Shx"

echo "${#name}"         # 9
echo "${name:0:5}"      # Amine
echo "${name:6}"        # Shx
echo "${name: -3}"      # Shx      (3 from the end)
echo "${name: -3:2}"    # Sh       (2 chars, starting 3 from the end)
echo "${name:2:-1}"     # ine Sh   (from 2, stop 1 before the end)

echo "--- the space trap ---"
echo "${name:-3}"       # Amine Shx  !  (default-value operator, name not empty)
echo "${name: -3}"      # Shx
echo "${name:(-3)}"     # Shx        (parentheses also work)

echo "--- real uses ---"
d=$(date +%F)                               # e.g. 2026-12-21
echo "Year=${d:0:4} Month=${d:5:2} Day=${d:8:2}"

msg="This is a very long message that does not fit in a small column"
echo "${msg:0:20}..."                       # truncate to 20 chars

echo "Initial: ${name:0:1}"                 # A

# Positions can be variables/expressions (no $ needed inside)
start=2; len=3
echo "${name:start:len}"                    # ine

# Same syntax on arrays: elements instead of characters
arr=(a b c d e)
echo "${arr[@]:1:2}"                        # b c

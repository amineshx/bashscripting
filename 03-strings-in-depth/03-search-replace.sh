#!/bin/bash
# =============================================================================
# 03-search-replace.sh  —  Slide 19: ${var/search/replace}
# =============================================================================
#
#   ${msg/old/new}    replace the FIRST match
#   ${msg//old/new}   replace EVERY match (global)    <- like sed s/old/new/g
#   ${msg/#old/new}   only if it matches at the START (# = start)
#   ${msg/%old/new}   only if it matches at the END   (% = end)
#   ${msg//old}       no replacement -> DELETE the matches
#
#  The search part is a GLOB:  [0-9] = one digit, * = any text, ? = one char.
#  Bash 5.2+: "&" in the replacement = the matched text. Write \& for a real &.
#
#  WHEN TO USE: small, simple changes on a variable (spaces -> _, fix a
#  word, delete a character). WHEN NOT: on whole files or with complex
#  regex -> use sed.
# =============================================================================

msg="I love bash, bash loves me"
echo "${msg/bash/Bash}"     # I love Bash, bash loves me
echo "${msg//bash/Bash}"    # I love Bash, Bash loves me
echo "${msg/#I/You}"        # You love bash, bash loves me
echo "${msg/%me/you}"       # I love bash, bash loves you
echo "${msg//bash}"         # I love ,  loves me   (spaces around "bash" stay)

# Anchors are strict: "love" is NOT at the start, so nothing changes.
echo "${msg/#love/LOVE}"    # unchanged

echo "--- globs in the search ---"
phone="0555 12 34 56"
echo "${phone// /}"         # 0555123456     delete every space
echo "${phone//[0-9]/#}"    # #### ## ## ##  every digit -> #

echo "--- & = the matched text (Bash 5.2+) ---"
name="Amine Shx"
if (( BASH_VERSINFO[0] > 5 || (BASH_VERSINFO[0] == 5 && BASH_VERSINFO[1] >= 2) )); then
    echo "${name/Amine/[&]}"        # [Amine] Shx
    echo "${name/Amine/R\&D}"       # R&D Shx   (escaped -> literal &)
else
    echo "(your bash is older than 5.2: & is literal there)"
fi

echo "--- real uses ---"
title="My Holiday Photos 2026"
slug="${title// /-}"              # spaces -> dashes
echo "${slug,,}"                  # my-holiday-photos-2026

csv_line="a;b;c"
echo "${csv_line//;/,}"           # a,b,c   change the separator

# Separators: if the text itself contains "/", escape it with \/
p="/usr/local/bin"
echo "${p//\//:}"                 # :usr:local:bin

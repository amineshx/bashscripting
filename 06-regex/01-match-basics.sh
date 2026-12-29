#!/bin/bash
# =============================================================================
# 01-match-basics.sh  —  Slide 39: regular expressions with =~
# =============================================================================
#
#  [[ text =~ regex ]]  is true when the regex matches SOMEWHERE in the text.
#  Bash uses POSIX Extended Regular Expressions (ERE): the same family as
#  grep -E and sed -E.
#
#   exit status 0 = matched     1 = no match     2 = the regex is invalid
#
#  Without anchors a regex means "CONTAINS". To test the WHOLE text, wrap it
#  in ^ ... $ (start / end).
#
#  GLOB vs REGEX: a glob (*.txt) describes file names, a regex describes any
#  text. They look alike but are NOT the same language (see 06-glob-vs-regex).
# =============================================================================

email="amine.shx@example.dz"
[[ $email =~ @ ]] && echo "has an @"

[[ abc123 =~ [0-9]+ ]]   && echo "contains digits"
[[ abc123 =~ ^[0-9]+$ ]] || echo "not only digits"
[[ 123 =~ ^[0-9]+$ ]]    && echo "123 is only digits"

echo "--- the three exit statuses"
[[ abc =~ b ]];      echo "match   -> $?"     # 0
[[ abc =~ z ]];      echo "nomatch -> $?"     # 1
re='a(b'                                      # unclosed (
[[ abc =~ $re ]];    echo "invalid -> $?"     # 2

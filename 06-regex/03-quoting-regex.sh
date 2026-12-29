#!/bin/bash
# =============================================================================
# 03-quoting-regex.sh  —  Slide 41: quote the text, never the regex
# =============================================================================
#
#  In [[ x =~ "a.c" ]] the QUOTED part is plain text: the dot only matches a
#  real dot. ShellCheck warns about it (SC2076).
#
#  Spaces and ( ) | < > confuse [[ ]]. Two ways that work:
#    1. escape them:      [[ $s =~ ^hello\ world$ ]]
#    2. BEST: put the regex in a variable and use it UNQUOTED:
#                         re='^hello world$';  [[ $s =~ $re ]]
#
#  You can MIX: the quoted part is literal, the rest is regex. Useful when a
#  variable holds text with dots in it (a version number):
#                         [[ $tag =~ ^"$prefix"-[0-9]+$ ]]
# =============================================================================

[[ abc =~ "a.c" ]] || echo "quoted   \"a.c\" vs abc: no match (dot is literal)"
[[ abc =~ a.c ]]   && echo "unquoted  a.c  vs abc: match"
[[ a.c =~ "a.c" ]] && echo "quoted   \"a.c\" vs a.c: match (real dot)"

s="hello world"
[[ $s =~ ^hello\ world$ ]] && echo "escaped space: match"
re='^hello world$'
[[ $s =~ $re ]]            && echo "regex in a variable: match"
[[ $s =~ "$re" ]]          || echo "quoted \$re: NO match (looks for the text '^hello world\$')"

echo "--- mix literal + regex"
prefix="v1.2"
for tag in v1.2-7 v1x2-7 v1.2-x; do
    if [[ $tag =~ ^"$prefix"-[0-9]+$ ]]; then echo "$tag: ok"; else echo "$tag: rejected"; fi
done
# v1x2-7 is rejected: the dot in "$prefix" is a real dot.

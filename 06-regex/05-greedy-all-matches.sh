#!/bin/bash
# =============================================================================
# 05-greedy-all-matches.sh  —  Slide 43: greedy matching, every match
# =============================================================================
#
#  .* is GREEDY: it takes as much as it can. ERE has NO lazy .*?
#  Instead write "anything but the end character":  [^>]*
#
#  =~ finds only the FIRST match. To get them all: loop, and cut the text
#  after each match with ${text#*"$match"}  (quoted = literal text).
#  Or, simpler, use grep -Eo (see 07-grep-sed.sh).
# =============================================================================

s="<b>bold</b>"

re='<(.*)>'
[[ $s =~ $re ]] && echo "greedy  <(.*)>     -> ${BASH_REMATCH[1]}"    # b>bold</b

re='<([^>]*)>'
[[ $s =~ $re ]] && echo "bounded <([^>]*)>  -> ${BASH_REMATCH[1]}"    # b

echo "--- every IP in a line"
text="ip 10.0.0.1 and 192.168.1.20"
re='([0-9]+\.){3}[0-9]+'

while [[ $text =~ $re ]]; do
    echo "${BASH_REMATCH[0]}"
    text=${text#*"${BASH_REMATCH[0]}"}   # drop everything up to the match
done

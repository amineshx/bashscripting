#!/bin/bash
# =============================================================================
# 02-building-blocks.sh  —  Slide 40: the building blocks of a regex
# =============================================================================
#
#  CHARACTERS                          ANCHORS & REPEATS (apply to the item before)
#   .          any single character     ^  $        start / end of the text
#   [abc]      one of a, b, c           *           0 or more times
#   [^abc]     any char except a,b,c    +           1 or more times
#   [a-z]      one char in a range      ?           0 or 1 time
#   [[:digit:]] a digit = [0-9]         {3}         exactly 3 times
#   [[:alpha:]] [[:alnum:]] letter/both {2,} {2,5}  2 or more / 2 to 5
#   [[:space:]] space, tab, newline     ( ... )     a group: repeat or capture
#   \.  \$  \(  the REAL character      a|b         a or b
#
#  Every regex below is in a variable: the safe way (see 03-quoting-regex).
# =============================================================================

t() {   # t REGEX TEXT  -> prints whether it matches
    if [[ $2 =~ $1 ]]; then r="match"; else r="-"; fi
    printf '%-22s %-14s %s\n' "$1" "$2" "$r"
}

printf '%-22s %-14s %s\n' REGEX TEXT RESULT
t 'a.c'              abc
t 'a.c'              ac
t 'a\.c'             abc          # \. = a real dot
t 'a\.c'             a.c
t '^[abc]+$'         cab
t '^[^0-9]+$'        hello1
t '^[[:digit:]]{3}$' 123
t '^[[:digit:]]{3}$' 1234
t '^[[:alpha:]]+$'   Amine
t '^colou?r$'        color        # ? : u is optional
t '^colou?r$'        colour
t '^(ab)+$'          ababab       # group repeated
t '^(cat|dog)s?$'    dogs
t '^[0-9]{2,4}$'     12345
t '[[:space:]]'      "a b"

#!/bin/bash
# PW4 – 6: one pipeline: the 5 most common login shells in /etc/passwd.
#   cut  -> keep field 7 (the shell)
#   sort -> put identical lines next to each other
#   uniq -c -> count each
#   sort -rn -> biggest count first
#   head -5 -> keep the top 5
cut -d: -f7 /etc/passwd | sort | uniq -c | sort -rn | head -5

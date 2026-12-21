#!/bin/bash
# PW3 – 1: length, first name, last name, initials "A.S." — only ${ }.
name="Amine Shx"
first="${name%% *}"      # remove the longest " *" from the end  -> Amine
last="${name#* }"        # remove the shortest "* " from the start -> Shx
echo "Length  : ${#name}"
echo "First   : $first"
echo "Last    : $last"
echo "Initials: ${first:0:1}.${last:0:1}."

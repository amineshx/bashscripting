#!/bin/bash
# PW2 – info.sh: user, home folder, current folder, two random numbers.
# printf with %-10s aligns the labels in a neat column.
printf '%-10s %s\n' "User:"    "$USER"
printf '%-10s %s\n' "Home:"    "$HOME"
printf '%-10s %s\n' "Folder:"  "$PWD"
printf '%-10s %s %s\n' "Random:" "$RANDOM" "$RANDOM"   # each read = new number

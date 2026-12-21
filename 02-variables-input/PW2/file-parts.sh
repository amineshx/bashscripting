#!/bin/bash
# PW2 – exercise 4: with file="report-2026-12.csv" print
#   the name without extension, the extension, the name in uppercase.
file="report-2026-12.csv"

echo "Without ext : ${file%.csv}"    # % removes ".csv" from the END
echo "Without ext : ${file%.*}"      # same but works for ANY extension
echo "Extension   : ${file##*.}"     # ## removes the LONGEST "*." from the start
echo "Uppercase   : ${file^^}"       # Bash 4+

#!/bin/bash
# PW8 – 2: the print_line bug, then the fix with local.
bad()  {         for (( i = 0; i < 10; i++ )); do printf '-'; done; printf '\n'; }
good() { local i; for (( i = 0; i < 10; i++ )); do printf '='; done; printf '\n'; }

echo "Bug:"
for (( i = 1; i <= 3; i++ )); do echo "Row $i"; bad; done    # only Row 1
echo "Fixed:"
for (( i = 1; i <= 3; i++ )); do echo "Row $i"; good; done   # 3 rows

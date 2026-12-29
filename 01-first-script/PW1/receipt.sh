#!/bin/bash
# PW1 – exercise 4 + bonus: an aligned receipt with printf.
#   names  -> %-12s  (12 chars, left aligned)
#   prices -> %8.2f  (8 chars, 2 decimals, right aligned)
# The total is typed by hand for now (the slide says we compute it later;
# see 11-real-scripts/receipt-calc.sh for the computed version).

line='----------------------'          # single quotes: nothing to expand

printf '%-12s %8s\n' "Item" "Price"   # header: same widths as the rows
printf '%s-\n' "$line"
printf '%-12s %8.2f\n' "Coffee"    3.5
printf '%-12s %8.2f\n' "Sandwich"  7.25
printf '%-12s %8.2f\n' "Water"     1
printf '%s-\n' "$line"
printf '%-12s %8.2f\n' "TOTAL"     11.75

#!/bin/bash
# =============================================================================
# 03-echo-vs-printf.sh  —  Slide 6: printing text with echo and printf
# =============================================================================
#
# echo   : prints its arguments + a new line. Simple.
# printf : prints a FORMAT string. NO new line unless you write \n.
#
# printf format codes:
#   %s       a string
#   %d       a whole number (integer)
#   %.2f     a number with 2 decimals        (3.5   -> 3.50)
#   %-10s    string padded to 10 chars, LEFT aligned  ("-" = left)
#   %8s      string padded to 8 chars, RIGHT aligned  (default = right)
#   %8.2f    number, 8 chars wide, 2 decimals, right aligned
#   %%       a literal % sign
#   \n \t    new line, tab
#
# WHEN TO USE WHICH?
#   echo   -> simple messages: echo "Done."
#   printf -> whenever the exact FORMAT matters: tables, decimals, no newline,
#             text that could start with "-" or contain backslashes.
#   echo -e / echo -n behave differently between shells (bash, sh, zsh,
#   macOS) -> printf behaves the SAME everywhere. Prefer printf in scripts.
#
# printf trick: if you give MORE arguments than % codes, printf REUSES the
# format for the rest. Very handy for printing lists (see the end).
# =============================================================================

name="Amine"

# --- 1. Same result, two ways -------------------------------------------------
echo "Hello, $name"                 # newline is automatic
printf 'Hello, %s\n' "$name"        # newline must be written: \n

# --- 2. What happens WITHOUT \n -----------------------------------------------
printf 'no newline here -> '        # the next output continues on this line
printf 'see?\n'

# --- 3. A table: the real reason to use printf --------------------------------
#  %-10s : item name, 10 chars, left aligned
#  %8s   : header "Price", 8 chars, right aligned
#  %8.2f : price, 8 chars, 2 decimals, right aligned -> columns line up
printf '%-10s %8s\n'   "Item"     "Price"
printf '%-10s %8.2f\n' "Coffee"   3.5
printf '%-10s %8.2f\n' "Sandwich" 7.25

# --- 4. %d and %% -------------------------------------------------------------
printf 'You scored %d%%\n' 87       # -> You scored 87%

# --- 5. Format reuse: one line per argument -----------------------------------
printf -- '- %s\n' apples bananas "dragon fruit"
#      ^^ "--" = "no more options", so a format starting with "-" is safe

# --- 6. Why echo is risky ------------------------------------------------------
var="-n"
echo "$var"          # bash's echo sees "-n" as an OPTION -> prints NOTHING
printf '%s\n' "$var" # printf prints it correctly: -n

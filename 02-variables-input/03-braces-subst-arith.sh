#!/bin/bash
# =============================================================================
# 03-braces-subst-arith.sh  —  Slide 11: ${name}, $( command ), $(( math ))
# =============================================================================
#
#  ${name}      Braces tell bash WHERE the variable name ends.
#               USE when text follows directly: "${greeting}s", "${n}th",
#               "${file}_backup". Required for arrays ${arr[1]}, for $10+
#               (${10}) and for all string operations ${x#..} ${x:-..}.
#               NOT NEEDED when a space/symbol already ends it: "$a $b".
#
#  $(command)   COMMAND SUBSTITUTION: runs the command, replaces itself with
#               its OUTPUT (trailing newlines removed).
#               Old syntax: `command` (backticks). Prefer $( ): easier to
#               read and it nests: $(dirname $(pwd)) vs `dirname \`pwd\``
#
#  $((expr))    ARITHMETIC: whole numbers only (integers).
#               No $ needed inside: $((count + 1)).
#               Operators: + - * / % (remainder) ** (power)
#               7 / 2 = 3  -> decimals are DROPPED (not rounded).
#               Need decimals? use bc or awk:  echo "7/2" | bc -l
#  ((expr))     Same math without $: used as a statement: ((count++))
# =============================================================================

# --- Braces -------------------------------------------------------------------
greeting="Hello"
echo "$greetings!"      # bash looks for a variable "greetings" -> empty -> "!"
echo "${greeting}s!"    # Hellos!

# --- Command substitution -----------------------------------------------------
today=$(date +%F)              # %F = YYYY-MM-DD
n=$(ls /etc | wc -l)           # how many entries in /etc
echo "$today: $n entries in /etc"

# Nesting: the name of the parent folder of the current folder
parent=$(basename "$(dirname "$PWD")")
echo "Parent folder: $parent"

# Old backtick form (works, but avoid it in new scripts)
old=`date +%Y`
echo "Year with backticks: $old"

# --- Arithmetic ---------------------------------------------------------------
count=5
count=$((count + 1))
echo "count = $count"          # 6

echo "7 / 2  = $(( 7 / 2 ))"   # 3   (integer division)
echo "7 % 2  = $(( 7 % 2 ))"   # 1   (remainder)
echo "2 ** 8 = $(( 2 ** 8 ))"  # 256 (power)

((count++))                    # statement form: add 1
((count += 10))                # add 10
echo "count = $count"          # 17

# Decimals: bash can't, an external tool can.
echo "7 / 2 with bc  = $(echo 'scale=2; 7/2' | bc 2>/dev/null || echo '(bc not installed)')"
echo "7 / 2 with awk = $(awk 'BEGIN { printf "%.2f", 7/2 }')"

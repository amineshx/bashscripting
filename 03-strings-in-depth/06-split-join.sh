#!/bin/bash
# =============================================================================
# 06-split-join.sh  —  Slide 22: splitting and joining strings
# =============================================================================
#
#  IFS = Internal Field Separator: the characters bash splits on.
#        Default = space, tab, newline.
#
#  IFS=, read -r a b c <<< "$csv"   split at commas into variables.
#        "IFS=, " written BEFORE the command changes IFS for THAT command only.
#  IFS=, read -ra parts <<< "$csv"  -a: put the pieces in an ARRAY.
#  "${arr[*]}"   JOIN elements with the FIRST character of IFS.
#  "${arr[@]}"   keeps elements SEPARATE (use it to loop / pass on).
#  ( IFS=-; echo "${arr[*]}" )      the ( ) subshell stops IFS from leaking
#                                   into the rest of the script.
#
#  read with default IFS also TRIMS leading/trailing spaces (inner kept).
#  ${word:i:1} in a for loop walks a string character by character.
#
#  WHEN TO USE: one line / one value. For whole CSV FILES use
#  "while IFS=, read -r ...; do ...; done < file" or awk.
# =============================================================================

csv="amine,shx,25,Algiers"

# --- split into named variables -----------------------------------------------
IFS=, read -r first last age city <<< "$csv"
echo "$first $last is $age, from $city"

# Fewer variables than fields: the LAST one gets the rest.
IFS=, read -r first rest <<< "$csv"
echo "first=$first rest=$rest"

# --- split into an array ------------------------------------------------------
IFS=, read -ra parts <<< "$csv"
echo "${#parts[@]} fields, last: ${parts[3]}"     # also: ${parts[-1]}

# --- join ---------------------------------------------------------------------
(IFS=-; echo "${parts[*]}")         # amine-shx-25-Algiers
(IFS=';'; echo "${parts[*]}")       # amine;shx;25;Algiers
# Join with a multi-char separator: printf + remove the trailing one
joined=$(printf '%s, ' "${parts[@]}"); echo "${joined%, }"

# Proof the ( ) kept IFS clean:
printf 'IFS is still the default: [%q]\n' "$IFS"

# --- trim spaces ---------------------------------------------------------------
s="   hello   world   "
read -r s <<< "$s"
echo "[$s]"                          # [hello   world]

# --- walk each character ------------------------------------------------------
word="bash"
for (( i = 0; i < ${#word}; i++ )); do
    printf '%s ' "${word:i:1}"       # b a s h
done
echo

# --- reverse a string (combining both ideas) ----------------------------------
rev=""
for (( i = ${#word} - 1; i >= 0; i-- )); do
    rev+="${word:i:1}"               # += appends to a string
done
echo "reversed: $rev"                # hsab

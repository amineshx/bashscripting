#!/bin/bash
# =============================================================================
# 02-quoting.sh  —  Slide 10: ALWAYS double-quote your variables
# =============================================================================
#
# When you write $var WITHOUT quotes, bash does two extra things to the value:
#   1) WORD SPLITTING : cuts it at every space/tab/newline -> several words
#   2) GLOBBING       : expands * ? [..] into matching FILE NAMES
#
# "$var"  (double quotes) -> value stays ONE word, variables still expand.
# '$var'  (single quotes) -> NOTHING expands, text is kept exactly as written.
#
# WHEN TO USE WHICH?
#   "..."  : almost always, whenever there's a $ inside  -> "$file", "Hi $name"
#   '...'  : fixed text containing $ ` \ ! that must stay literal
#            -> printf formats, regexes, awk/sed programs: awk '{print $1}'
#   no quotes : only when you WANT splitting (rare) or inside [[ ]] / (( ))
#
# This example works in a temporary folder so it never touches your files.
# =============================================================================

# mktemp -d creates a new empty folder like /tmp/tmp.Xa81 and prints its name.
sandbox=$(mktemp -d)
cd "$sandbox" || exit 1

filename="my file.txt"

# --- The bug: no quotes -------------------------------------------------------
touch $filename        # WRONG: bash runs  touch my file.txt  -> 2 files: "my" and "file.txt"
echo "After touch \$filename (no quotes):"
ls -1

# --- The fix: quotes ----------------------------------------------------------
touch "$filename"      # RIGHT: bash runs  touch "my file.txt" -> 1 file
echo "After touch \"\$filename\" (quoted):"
ls -1
# Imagine the same mistake with:  rm $filename   -> it deletes "my" and "file.txt"!

# --- Globbing danger ----------------------------------------------------------
pattern="*"
echo "Unquoted \$pattern: " $pattern     # * becomes every file in the folder!
echo "Quoted   \$pattern:  $pattern"      # just a star

# --- Double vs single quotes --------------------------------------------------
name="Amine"
echo "Hello, $name"    # Hello, Amine   (expanded)
echo 'Hello, $name'    # Hello, $name   (literal)

# Mixing: you can glue quoted parts together.
echo 'Price: $5 for '"$name"   # Price: $5 for Amine

# Need a literal $ or " inside double quotes? Escape with \
echo "He said \"hi\" and paid \$5"

# Clean up the sandbox.
cd / && rm -r "$sandbox"

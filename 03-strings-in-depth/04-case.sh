#!/bin/bash
# =============================================================================
# 04-case.sh  —  Slide 20: changing UPPER/lower case (Bash 4+)
# =============================================================================
#
#   ${name^}       first letter UP           ^  = up   (one = first char)
#   ${name^^}      every letter UP           ^^ = all
#   ${NAME,}       first letter down         ,  = down
#   ${NAME,,}      every letter down
#   ${name~~}      SWAP case of every letter ( ~ = first only )
#   ${name^^[aeiou]}  only the letters matching the pattern
#
#   declare -u var   var is ALWAYS stored in uppercase
#   declare -l var   var is ALWAYS stored in lowercase
#
#  Needs Bash 4+: NOT the old /bin/bash 3.2 on macOS.
#
#  WHEN TO USE:
#   - compare user answers without caring about case:  ${answer,,} == yes
#   - normalise data: emails/usernames to lowercase, codes to uppercase
#   - capitalise names for display
#  Older alternative (works everywhere, starts a process): tr 'a-z' 'A-Z'
# =============================================================================

name="amine shx"
NAME="AMINE SHX"

echo "${name^}"          # Amine shx
echo "${name^^}"         # AMINE SHX
echo "${NAME,}"          # aMINE SHX
echo "${NAME,,}"         # amine shx
echo "${name~~}"         # AMINE SHX
echo "${name^^[aeiou]}"  # AmInE shx

echo "--- capitalize every word ---"
read -ra words <<< "$name"     # split into an array: (amine shx)
echo "${words[@]^}"            # Amine Shx   (^ applied to EACH element)

echo "--- declare -u / -l ---"
declare -u up                  # from now on, up is always uppercase
up="amine"
echo "$up"                     # AMINE
declare -l low
low="HeLLo"
echo "$low"                    # hello

echo "--- case-insensitive answer ---"
# Test without typing:  echo YES | ./04-case.sh
read -rp "Continue? (yes/no) " answer
if [[ ${answer,,} == yes ]]; then    # accepts yes, YES, Yes, yEs...
    echo "OK, continuing."
else
    echo "Stopped."
fi

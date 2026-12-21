#!/bin/bash
# =============================================================================
# receipt-calc.sh — read "item,price,qty" lines and print an aligned receipt
#                   with a COMPUTED total  (the follow-up to PW1's receipt.sh)
# =============================================================================
#
# USAGE
#   ./receipt-calc.sh [FILE]           read lines from FILE
#   ./receipt-calc.sh < FILE           read lines from stdin (slide 29)
#   ./receipt-calc.sh                  no file and keyboard input -> demo data
#
# INPUT FORMAT (one item per line, # = comment, empty lines ignored)
#   Coffee,3.50,2
#   Sandwich,7.25,1
#
# THE DECIMAL PROBLEM
#   $(( )) only knows WHOLE numbers (slide 11): 3.50 is invalid there.
#   Trick: work in CENTS. "3.50" -> 350, do integer math, and print
#   with ${total:0:-2}.${total: -2} or with printf "%d.%02d".
#
# CONCEPTS: IFS=, read (22), ${x%.*} ${x#*.} (18), ${x:0:2} padding (17),
#   $(( )) (11), printf (6), < file / here-doc / -t 0 stdin check (29,30)
# =============================================================================

# Convert "3.5" / "3.50" / "3" into cents (350 / 350 / 300).
to_cents() {
    local p="$1" whole frac
    whole="${p%%.*}"                  # before the dot
    if [[ $p == *.* ]]; then
        frac="${p#*.}00"              # after the dot, padded: "5" -> "500"
        frac="${frac:0:2}"            # keep 2 digits: "50"
    else
        frac="00"
    fi
    # 10# forces base 10: otherwise "08" would be read as octal (an error)
    echo $(( 10#${whole:-0} * 100 + 10#$frac ))
}

# Print cents as euros: 1175 -> 11.75
money() { printf '%d.%02d' $(( $1 / 100 )) $(( $1 % 100 )); }

# Choose the input:
#   a file argument             -> read it
#   stdin is NOT a terminal     -> data is piped/redirected in, read stdin
#   otherwise                   -> use demo data from a here-document
if [[ -n $1 ]]; then
    exec < "$1" || exit 1             # exec < file : the rest of the script reads FILE
elif [[ -t 0 ]]; then                 # -t 0 : stdin (fd 0) is a terminal
    exec < <(cat <<'EOF'
# demo data
Coffee,3.50,2
Sandwich,7.25,1
Water,1,3
Croissant,1.8,2
EOF
)
fi

line='----------------------------------------'
printf '%-16s %5s %8s %9s\n' "Item" "Qty" "Price" "Subtotal"
echo "$line"

total=0
count=0
# Read each line, split at commas. "|| [[ -n $name ]]" also handles a
# last line without a final newline.
while IFS=, read -r name price qty || [[ -n $name ]]; do
    [[ -z $name || $name == \#* ]] && continue      # skip empty and # lines
    qty="${qty:-1}"                                 # missing qty -> 1
    cents=$(to_cents "$price")
    sub=$(( cents * qty ))
    total=$(( total + sub ))
    count=$(( count + qty ))
    printf '%-16s %5d %8s %9s\n' "${name:0:16}" "$qty" "$(money "$cents")" "$(money "$sub")"
done

echo "$line"
printf '%-16s %5d %8s %9s\n' "TOTAL" "$count" "" "$(money "$total")"

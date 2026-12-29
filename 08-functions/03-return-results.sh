#!/bin/bash
# =============================================================================
# 03-return-results.sh  —  Slide 58: returning results, status and output
# =============================================================================
#
#  A function has TWO ways to give something back:
#   return N   an EXIT STATUS 0–255 (0 = success). Never text, never > 255.
#   echo value the real RESULT: the caller captures it with $( )
#   >&2        messages for the user: kept OUT of the captured result
#
#  Without return, a function returns the status of its LAST command, so a
#  function that ends with a test can be used directly in "if".
#
#  Both at once:  if ! ext=$(get_extension "$f"); then ... fi
# =============================================================================

get_extension() {
    local file=$1
    if [[ $file != *.* ]]; then
        echo "No extension: $file" >&2      # to the screen, not into $( )
        return 1
    fi
    echo "${file##*.}"
}

echo "$(get_extension photo.jpg)"
if ! ext=$(get_extension Makefile); then
    echo "Could not get it"
fi

echo "--- status only: ends with a test"
user_exists() {
    getent passwd "$1" > /dev/null        # status of the last command
}
for u in root nobody_here; do
    if user_exists "$u"; then echo "$u exists"; else echo "$u does not exist"; fi
done

echo "--- return is NOT for numbers"
add_wrong() { return $(( $1 + $2 )); }
add_wrong 200 100; echo "200+100 via return: $?"    # 44  (300 % 256)
add() { echo $(( $1 + $2 )); }
echo "200+100 via echo:   $(add 200 100)"

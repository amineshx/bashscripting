#!/bin/bash
# =============================================================================
# 07-array-operations.sh  —  Slide 23: one operation on EVERY array element
# =============================================================================
#
#  Every ${..} string operation also works on "${arr[@]}": bash applies it
#  to EACH element and keeps them separate.
#
#   "${files[@]%.jpg}"        remove .jpg from each
#   "${files[@]/%.jpg/.png}"  replace .jpg at the end of each with .png
#   "${files[@]^}"            capitalize each
#
#  Bulk rename with mv in a for loop:
#   - "mv -- "    : "--" = end of options, so a file named "-x.jpg" is safe
#   - TEST FIRST with "echo mv ..." (dry run), and in a COPY of the folder
#   - shopt -s nullglob : if no file matches *.JPG, the loop runs ZERO
#     times. Without it, the loop runs once with the literal text "*.JPG"
#     and mv fails with "cannot stat '*.JPG'".
#
# This demo works in a temporary folder.
# =============================================================================

files=(holiday.jpg cv.jpg "my photo.jpg")
printf '%s\n' "${files[@]%.jpg}"         # holiday / cv / my photo
printf '%s\n' "${files[@]/%.jpg/.png}"   # holiday.png / cv.png / my photo.png
printf '%s\n' "${files[@]^}"             # Holiday.jpg / Cv.jpg / My photo.jpg

echo "=== bulk rename demo in a sandbox ==="
dir=$(mktemp -d)
cd "$dir" || exit 1
touch "my photo.JPG" "summer trip.jpg" "cv.JPG" "notes.txt"
echo "Before:"; ls -1

shopt -s nullglob                 # no match -> empty list, not the pattern

# Step 1: DRY RUN. Only prints what would happen.
echo "--- dry run ---"
for f in *\ *; do                 # *\ * = names containing a space
    printf 'mv -- %q %q\n' "$f" "${f// /_}"   # %q shows the quoting
done

# Step 2: the real thing.
for f in *\ *; do
    mv -- "$f" "${f// /_}"        # every space -> _
done
for f in *.JPG; do
    mv -- "$f" "${f%.JPG}.jpg"    # drop ".JPG", add ".jpg"
done

echo "After:"; ls -1
cd / && rm -r "$dir"

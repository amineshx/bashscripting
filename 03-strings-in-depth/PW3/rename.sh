#!/bin/bash
# PW3 – 6: in a TEST folder, spaces -> _ and .JPG -> .jpg in every file name.
# Usage: ./rename.sh FOLDER       (default: creates a demo folder in /tmp)
# Safety: works only inside the given folder; prints each rename.

dir="${1:-}"
if [[ -z $dir ]]; then                       # no folder given -> make a demo one
    dir=$(mktemp -d)
    touch "$dir/my photo.JPG" "$dir/beach day.jpg" "$dir/cv.JPG"
    echo "Demo folder: $dir"
fi
cd "$dir" || exit 1

shopt -s nullglob                            # no match -> loop doesn't run
for f in *\ *; do
    echo "rename: '$f' -> '${f// /_}'"
    mv -- "$f" "${f// /_}"
done
for f in *.JPG; do
    echo "rename: '$f' -> '${f%.JPG}.jpg'"
    mv -- "$f" "${f%.JPG}.jpg"
done
ls -1

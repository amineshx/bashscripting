#!/bin/bash
# =============================================================================
# bulk-rename.sh — clean up file names in a folder, safely
# =============================================================================
#
# USAGE
#   ./bulk-rename.sh [-n] [-l] [-s] [-p PREFIX] FOLDER
#
# OPTIONS (at least one of -l -s -p is needed)
#   -n          DRY RUN: only print what would be renamed. USE IT FIRST!
#   -s          replace spaces with "_"           ("my photo.jpg" -> "my_photo.jpg")
#   -l          lowercase the extension           ("a.JPG" -> "a.jpg")
#   -p PREFIX   add a prefix to every file        (-p 2026_ : "a.jpg" -> "2026_a.jpg")
#   -h          show this help
#
# EXAMPLES
#   ./bulk-rename.sh -n -s -l ~/Pictures/trip      # preview
#   ./bulk-rename.sh    -s -l ~/Pictures/trip      # do it
#
# SAFETY
#   - never overwrites: if the new name already exists, the file is skipped
#   - "mv --" so names starting with "-" are not read as options
#   - only regular files in FOLDER (no sub-folders, not recursive)
#
# CONCEPTS: option parsing with while + shift (27), ${f// /_} (19),
#   ${f##*.} ${f%.*} ${ext,,} (18,20), "$@" (26), stderr + exit codes (27,28)
#   (while / case / if are fully covered in block 05 of the course;
#    getopts, the standard option parser, in block 07)
# =============================================================================

usage() {
    # Print the comment block at the top of this file as help:
    # sed prints lines 3..24, and strips the leading "# ".
    sed -n '3,24s/^# \{0,1\}//p' "$0"
}

# ---- 1. Parse options ----------------------------------------------------------
dry_run=""
spaces=""
lower_ext=""
prefix=""

# Loop while $1 starts with "-". Each option is consumed with shift.
while [[ $1 == -* ]]; do
    case "$1" in
        -n) dry_run=1 ;;
        -s) spaces=1 ;;
        -l) lower_ext=1 ;;
        -p) prefix="${2:?option -p needs a value}"   # required value (slide 21)
            shift ;;                                 # extra shift: consume the value
        -h|--help) usage; exit 0 ;;
        --) shift; break ;;                          # "--" = end of options
        *)  echo "Unknown option: $1 (try -h)" >&2; exit 1 ;;
    esac
    shift
done

# After the options, exactly ONE argument must remain: the folder.
if [[ $# -ne 1 ]]; then
    echo "Usage: $(basename "$0") [-n] [-l] [-s] [-p PREFIX] FOLDER  (try -h)" >&2
    exit 1
fi
if [[ -z $spaces$lower_ext$prefix ]]; then          # all three empty?
    echo "Nothing to do: give at least one of -s -l -p" >&2
    exit 1
fi

dir="$1"
cd -- "$dir" || exit 1                              # cd prints its own error

# ---- 2. Rename -----------------------------------------------------------------
shopt -s nullglob          # empty folder -> loop runs 0 times (slide 23)
renamed=0
skipped=0

for f in *; do
    [[ -f $f ]] || continue                         # skip folders, links to dirs...

    new="$f"
    [[ -n $spaces ]] && new="${new// /_}"           # all spaces -> _

    # Lowercase the extension only if the name HAS one (a dot not at position 0)
    if [[ -n $lower_ext && $new == ?*.* ]]; then
        ext="${new##*.}"                            # text after the last dot
        new="${new%.*}.${ext,,}"                    # name + "." + lowercase ext
    fi

    new="${prefix}${new}"                           # empty prefix = no change

    [[ $new == "$f" ]] && continue                  # nothing changed

    if [[ -e $new ]]; then                          # never overwrite
        echo "SKIP  '$f' -> '$new' (already exists)" >&2
        skipped=$((skipped + 1))
        continue
    fi

    if [[ -n $dry_run ]]; then
        printf 'WOULD %q -> %q\n' "$f" "$new"
    else
        mv -- "$f" "$new" && printf 'DONE  %q -> %q\n' "$f" "$new"
    fi
    renamed=$((renamed + 1))
done

# ---- 3. Summary (${dry_run:+...} prints the note only in dry-run mode) ---------
echo "$renamed renamed, $skipped skipped${dry_run:+ (dry run: nothing changed)}"

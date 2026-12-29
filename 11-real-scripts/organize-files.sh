#!/bin/bash
# =============================================================================
# organize-files.sh — sort the files of a folder into sub-folders by type
# =============================================================================
#
# USAGE
#   ./organize-files.sh [-n] DIR       -n = dry run: only show what would move
#   ./organize-files.sh --demo         try it on a temporary folder
#
#   Images/  Documents/  Archives/  Audio/  Video/  Code/  Other/
#
# EXAMPLES
#   ./organize-files.sh --demo
#   ./organize-files.sh -n ~/Downloads        (look first!)
#   ./organize-files.sh ~/Downloads
#
# CONCEPTS USED
#   case with glob patterns on ${f,,} (07, 03) · nullglob + for over a glob (07)
#   associative array to count moves (05) · functions + local (08)
#   mv -n -- (never overwrite, safe with names starting with -) · trap EXIT (09)
# =============================================================================
set -euo pipefail

dry_run=false

usage() {
    echo "Usage: $(basename "$0") [-n] DIR   |   $(basename "$0") --demo" >&2
    exit 1
}

category() {                     # category FILE -> folder name
    local name=${1,,}            # lowercase: .JPG and .jpg are the same
    case $name in
        *.jpg | *.jpeg | *.png | *.gif | *.webp | *.svg) echo Images ;;
        *.pdf | *.doc | *.docx | *.odt | *.txt | *.md | *.xlsx | *.pptx | *.csv) echo Documents ;;
        *.zip | *.tar | *.tar.gz | *.tgz | *.rar | *.7z | *.xz) echo Archives ;;
        *.mp3 | *.wav | *.flac | *.ogg) echo Audio ;;
        *.mp4 | *.mkv | *.avi | *.mov | *.webm) echo Video ;;
        *.sh | *.py | *.c | *.js | *.html | *.css | *.json) echo Code ;;
        *) echo Other ;;
    esac
}

organize() {
    local dir=$1 f base cat
    declare -A moved=()
    shopt -s nullglob dotglob
    for f in "$dir"/*; do
        [[ -f $f ]] || continue              # skip folders (and our own folders)
        base=${f##*/}
        cat=$(category "$base")
        if $dry_run; then
            printf '[dry run] %-30s -> %s/\n' "$base" "$cat"
        else
            mkdir -p "$dir/$cat"
            mv -n -- "$f" "$dir/$cat/"
        fi
        moved[$cat]=$(( ${moved[$cat]:-0} + 1 ))
    done
    if (( ${#moved[@]} == 0 )); then
        echo "No files to organize in $dir"
        return
    fi
    echo "--- summary"
    for cat in "${!moved[@]}"; do
        printf '%-10s %d file(s)\n' "$cat" "${moved[$cat]}"
    done | sort
}

demo() {
    # NOT local: the EXIT trap runs after demo() has returned, when a local
    # variable is gone (set -u would then stop with "d: unbound variable").
    demo_dir=$(mktemp -d)
    trap 'rm -rf "$demo_dir"' EXIT
    local d=$demo_dir
    touch "$d"/{photo.JPG,cv.pdf,"my song.mp3",backup.tar.gz,script.sh,notes.txt,README,clip.mp4}
    echo "Demo folder: $d"; ls "$d"; echo
    organize "$d"
    echo; echo "--- result"
    (cd "$d" && find . -type f | sort)
}

main() {
    [[ ${1:-} == --demo ]] && { demo; return; }
    [[ ${1:-} == -n ]] && { dry_run=true; shift; }
    (( $# == 1 )) || usage
    [[ -d $1 ]] || { echo "Not a directory: $1" >&2; exit 1; }
    organize "${1%/}"
}

main "$@"

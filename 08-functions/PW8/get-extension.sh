#!/bin/bash
# PW8 – bonus: get_extension that handles archive.tar.gz.
# Choice: return "tar.gz" for known double extensions, else the last one.
# (${f#*.} would be wrong: "my.report.pdf" -> "report.pdf".)
get_extension() {
    local file=${1##*/}               # drop the folder part first
    if [[ $file != *.* || $file == .* && ${file:1} != *.* ]]; then
        echo "No extension: $1" >&2   # "Makefile", ".bashrc"
        return 1
    fi
    case $file in
        *.tar.gz | *.tar.bz2 | *.tar.xz) echo "tar.${file##*.}" ;;
        *)                               echo "${file##*.}" ;;
    esac
}
for f in photo.jpg archive.tar.gz my.report.pdf backup.tar.xz Makefile .bashrc /a.b/c; do
    if ext=$(get_extension "$f"); then printf '%-16s -> %s\n' "$f" "$ext"; fi
done

#!/bin/bash
# PW3 – 2: file name, folder, extension, name without extension.
# Usage: ./path.sh [PATH]   (default: an example path)
p="${1:-/home/amine/docs/report.final.pdf}"
f="${p##*/}"                         # file name
echo "File name     : $f"
echo "Folder        : ${p%/*}"
echo "Extension     : ${p##*.}"
echo "No extension  : ${f%.*}"
echo "--- compare ---"
echo "basename      : $(basename "$p")"
echo "dirname       : $(dirname "$p")"

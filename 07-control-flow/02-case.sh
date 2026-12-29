#!/bin/bash
# =============================================================================
# 02-case.sh  —  Slide 50: case, one value against many patterns
# =============================================================================
#
#   case $value in
#       pattern)      commands ;;     one option, ;; ends it
#       a | b)        commands ;;     several patterns, same code
#       [Yy]*)        commands ;;     patterns are GLOBS (file-name wildcards)
#       *)            commands ;;     default: put it LAST
#   esac                              <- "case" backwards
#
#  USE case instead of a long if/elif chain that compares ONE variable to
#  fixed values: menu choices, sub-commands (start|stop|restart), y/n answers,
#  file extensions.
#
# Try:  echo BMW | ./02-case.sh
# =============================================================================

read -rp "Car brand: " car

case $car in
    Tesla)
        echo "Made in the USA" ;;
    BMW | Audi | Porsche)
        echo "Made in Germany" ;;
    Toyota | Mazda | Subaru)
        echo "Made in Japan" ;;
    *)
        echo "Unknown brand" ;;
esac

echo "--- glob patterns in case"
for f in photo.JPG notes.txt archive.tar.gz Makefile; do
    case $f in
        *.[Jj][Pp][Gg] | *.png) kind="image"   ;;
        *.txt | *.md)           kind="text"    ;;
        *.tar.gz | *.zip)       kind="archive" ;;
        *)                      kind="other"   ;;
    esac
    printf '%-16s %s\n' "$f" "$kind"
done

echo "--- yes / no"
for ans in y YES No maybe; do
    case $ans in
        [Yy] | [Yy][Ee][Ss]) echo "$ans -> yes" ;;
        [Nn] | [Nn][Oo])     echo "$ans -> no"  ;;
        *)                   echo "$ans -> ?"   ;;
    esac
done

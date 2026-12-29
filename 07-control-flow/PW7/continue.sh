#!/bin/bash
# PW7 – 2: y / yes / Y / YES -> continue, n / no -> stop, else exit 2.
read -rp "Continue? [y/n] " ans
case $ans in
    y | yes | Y | YES) echo "Continuing" ;;
    n | no  | N | NO)  echo "Stopping"; exit 0 ;;
    *)                 echo "Invalid answer: $ans" >&2; exit 2 ;;
esac

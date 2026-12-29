#!/bin/bash
# A tiny menu with case.
echo "1) Show the date"
echo "2) Show who I am"
echo "3) Show this folder"
read -rp "Choose 1, 2 or 3: " choice
case $choice in
    1) date ;;
    2) whoami ;;
    3) pwd ;;
    *) echo "Wrong choice" ;;
esac

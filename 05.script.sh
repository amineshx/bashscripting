#!/usr/bin/bash

option=$1

case $option in
hi) echo "$option is hi" ;;
bimbim) echo "$option is bimbim" ;;
*) echo "$option is not hi or bimbim" ;;
esac
#!/bin/bash
# PW3 – 4: read a full name and capitalize every word.
read -rp "Full name: " full
read -ra w <<< "${full,,}"      # lowercase first (so "aMINE" -> "Amine"), then split
echo "${w[@]^}"                 # ^ on each element

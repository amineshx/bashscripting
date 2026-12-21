#!/bin/bash
# PW3 – 3: "0555 12 34 56" -> 0555123456 -> 0555-12-34-56
p="0555 12 34 56"
p="${p// /}"                                       # delete all spaces
echo "$p"
echo "${p:0:4}-${p:4:2}-${p:6:2}-${p:8:2}"          # rebuild with substrings

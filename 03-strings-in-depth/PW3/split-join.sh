#!/bin/bash
# PW3 – 5: split into 4 variables, print a sentence, join again with ;
csv="amine,shx,25,Algiers"
IFS=, read -r first last age city <<< "$csv"
echo "$first $last is $age years old and lives in $city."
IFS=, read -ra a <<< "$csv"
(IFS=';'; echo "${a[*]}")       # amine;shx;25;Algiers

#!/bin/bash
# Read a CSV "item,quantity,price" and compute the total.
file=data/shopping.csv
total=0
while IFS=, read -r item qty price; do
    cost=$((qty * price))
    echo "$item: $qty x $price = $cost DA"
    total=$((total + cost))
done < "$file"
echo "Total: $total DA"

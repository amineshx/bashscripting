#!/usr/bin/bash

# for

# for item in amine shx bibibi asdas;do 
# echo $item
# done

# for i in {1..10};do 
# echo $i
# done


# for i in {1..10..2};do 
# echo $i
# done


# while 
count=1 
while [ $count -le 6 ]; do 
echo $count
((count++))
done

count=0
until [ $count -gt 3]; do
echo $count 
((count++))
done
#!/usr/bin/bash

# var
name="amine"
name="machi maine"
echo "my name is $name"

#const
readonly hello="world!"
echo $hello



#array 

arr=(1 2 "hi" 23 "who")
echo "this is index 2 ${arr[2]}"
echo "this is the arr length ${#arr[*]}"
echo ${arr[*]} # print the arr
echo ${arr[*]:2:4} 

arr+=(12 "jsp" "li jat") # append
echo ${arr[*]}

arr[2]="idk"
echo ${arr[*]}



declare -A mayArr

mayArr=( [name]=Amine [lastname]=Shx )
echo ${mayArr[name]}
echo ${mayArr[lastname]}

mayArr+=( [mat]=2121310 )
echo ${mayArr[mat]}




#!/usr/bin/bash

let x=(5+4)
let y=(6-2)
let z=(x/y)

((h=6*0))

echo $x $y $z $h

let x++
echo $x


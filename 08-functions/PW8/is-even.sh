#!/bin/bash
# PW8 – 3: is_even N returns 0 or 1, no output; used in an if.
is_even() {
    (( $1 % 2 == 0 ))          # status of (( )) = the function's status
}
for n in 4 7 0 -2; do
    if is_even "$n"; then echo "$n is even"; else echo "$n is odd"; fi
done

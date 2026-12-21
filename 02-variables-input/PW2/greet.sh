#!/bin/bash
# PW2 – greet.sh: ask a name; if the user only presses Enter -> "stranger".
read -rp "What's your name? " name
# ${name:-stranger}: the colon means "empty OR unset" -> Enter gives "".
echo "Hello, ${name:-stranger}!"

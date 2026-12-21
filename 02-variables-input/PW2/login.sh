#!/bin/bash
# PW2 – login.sh: username + hidden password; print only the password LENGTH.
read -rp  "Username: " username
read -rsp "Password: " password     # -s hides the typing
echo                                # move to a new line (Enter wasn't echoed)
echo "Welcome, $username. Your password has ${#password} characters."

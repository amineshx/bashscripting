#!/bin/bash
# =============================================================================
# 06-read-input.sh  —  Slide 14: reading user input with read
# =============================================================================
#
#   read -r name         read ONE line into the variable "name"
#
# OPTIONS
#   -r          keep backslashes as they are. ALWAYS use it.
#               Without -r:  C:\Users\amine  becomes  C:Usersamine
#               (only skip -r if you really want \ to escape things: ~never)
#   -p "text"   show a prompt on the same line. USE for interactive questions.
#               (without it, you'd need an echo/printf before read)
#   -s          silent: hide what the user types. USE for passwords/tokens.
#               Then print an empty echo: the Enter key isn't shown either.
#   -t 5        timeout: give up after 5 s. read then FAILS (exit code > 128).
#               USE for "press Enter within 5 s or I continue".
#   -a arr      split the line into an ARRAY (see chapter 03)
#   -n 1        return after 1 character (no Enter needed): y/n questions.
#
#   read -r a b c   splits on spaces: a=1st word, b=2nd, c=ALL THE REST
#
# Options can be grouped:  read -rsp "Password: " pw   (= -r -s -p ...)
#
# Non-interactive test:
#   printf 'amine\nsecret123\n' | ./06-read-input.sh
# =============================================================================

# --- 1. Prompt + hidden password ---------------------------------------------
read -rp "Username: " username
read -rsp "Password: " password
echo                                   # new line after the hidden input

echo "Logging in as $username"
echo "(password: ${#password} chars)"  # NEVER print the password itself

# --- 2. Default value when the user just presses Enter -----------------------
# Show the default in the prompt so the user knows what Enter means.
read -rp "Port [8080]: " port
port=${port:-8080}
echo "Using port $port"

# --- 3. Several variables: the LAST one gets the rest of the line ------------
read -r first rest <<< "Amine Shx the bash learner"
#                  ^^^ here-string: feeds this text to read (chapter 04)
echo "first=[$first] rest=[$rest]"

# --- 4. Why -r matters --------------------------------------------------------
read path_bad <<< 'C:\Users\amine'
read -r path_good <<< 'C:\Users\amine'
echo "without -r: $path_bad"           # C:Usersamine
echo "with -r   : $path_good"          # C:\Users\amine

# --- 5. Timeout ---------------------------------------------------------------
# If nothing comes within 3 s, read fails and the || branch runs.
if read -rt 3 -p "Answer within 3 seconds: " answer; then
    echo "You said: $answer"
else
    echo
    echo "Too slow (or no input) -> using default 'no'"
    answer="no"
fi

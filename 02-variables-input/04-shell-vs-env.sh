#!/bin/bash
# =============================================================================
# 04-shell-vs-env.sh  —  Slide 12: shell variables vs environment variables
# =============================================================================
#
#  SHELL variable       : city="Sofia"
#                         visible ONLY in the current shell/script.
#  ENVIRONMENT variable : export city
#                         copied to EVERY program this shell starts
#                         (child processes). Children get a COPY: if they
#                         change it, the parent does not see the change.
#
#  VAR=value command    : set the variable for THAT ONE command only.
#                         e.g.  LANG=C sort file   TZ=Asia/Tokyo date
#
#  env                  : list all environment variables
#  declare -p var       : show how a variable is defined (-x = exported)
#
# WHEN TO EXPORT?
#   Only when another program needs the value (a config for a child script,
#   PATH, EDITOR...). Inside one script, plain variables are enough.
# =============================================================================

city="Sofia"
# bash -c '...' starts a NEW bash (a child process) running that code.
# Single quotes: OUR shell must not expand $city, the CHILD must.
bash -c 'echo "Child before export: [$city]"'   # []     the child can't see it

export city
bash -c 'echo "Child after export:  [$city]"'   # [Sofia]

# One command only: the child sees Plovdiv, our variable is unchanged.
city="Plovdiv" bash -c 'echo "One-shot value:      [$city]"'
echo "Back in parent:      [$city]"            # Sofia

# Children can't change the parent's variables.
bash -c 'city="Changed"; echo "Child changed it to: [$city]"'
echo "Parent still has:    [$city]"

# --- Built-in variables bash gives you ----------------------------------------
echo
echo "HOME         = $HOME"         # your home folder
echo "USER         = $USER"         # your user name
echo "PWD          = $PWD"          # current folder
echo "RANDOM       = $RANDOM"       # 0..32767, new value at EVERY read
echo "RANDOM again = $RANDOM"
echo "HOSTNAME     = $HOSTNAME"     # machine name
echo "BASH_VERSION = $BASH_VERSION"
sleep 1
echo "SECONDS      = $SECONDS"      # seconds since the script started (here ~1)

# Random number in a range 1..6 (a dice): % gives the remainder 0..5, +1 -> 1..6
echo "Dice roll    = $(( RANDOM % 6 + 1 ))"

# Show the first 5 environment variables
echo
echo "A few lines of 'env':"
env | head -5

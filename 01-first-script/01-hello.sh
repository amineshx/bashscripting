#!/bin/bash
# =============================================================================
# 01-hello.sh  —  Slide 4: anatomy of a script
# =============================================================================
#
# A script is just a text file full of commands. You make one in 4 steps:
#
#   1) nano hello.sh       -> create the file (".sh" is ONLY a convention,
#                             Linux does not care about extensions)
#   2) #!/bin/bash         -> the SHEBANG: the very first line. It tells the
#                             kernel which program must run this file.
#   3) chmod +x hello.sh   -> give the file permission to be executed
#   4) ./hello.sh          -> run it. "./" means "the file in THIS folder"
#
# ---------------------------------------------------------------------------
# The shebang: two ways to write it
# ---------------------------------------------------------------------------
#   #!/bin/bash           -> always uses /bin/bash.
#                            USE IT: on Linux, where /bin/bash is a modern bash.
#   #!/usr/bin/env bash   -> uses the FIRST "bash" found in your $PATH.
#                            USE IT: on macOS/BSD, where /bin/bash is old (3.2)
#                            and you installed a newer one with brew.
#
# RULES for the shebang:
#   - it MUST be line 1, column 1: no empty line, no space before "#!"
#   - if it is missing, "./script" is run by your current shell, which might
#     not be bash (e.g. zsh, sh) -> strange bugs.
#
# Try it:
#   chmod +x 01-hello.sh
#   ./01-hello.sh
# =============================================================================

# echo prints its arguments followed by a new line.
echo "Hello, World"

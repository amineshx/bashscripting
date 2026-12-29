#!/bin/bash
# =============================================================================
# 02-common-errors.sh  —  Slide 71: common errors and their fixes
# =============================================================================
#
#  MESSAGE                          CAUSE -> FIX
#  Permission denied                no execute permission -> chmod +x or bash script.sh
#  /bin/bash^M: bad interpreter     Windows line endings -> dos2unix or sed -i 's/\r$//'
#  command not found                missing ./, a typo, or spaces around =
#  unbound variable                 set -u caught an unset variable -> ${name:-default}
#  unexpected end of file           missing fi, done or a quote -> bash -n
#  [amine: command not found        no space after [ or before ]
#  unary operator expected          unquoted empty variable in [ ] -> quote it or use [[ ]]
#  integer expected                 not a whole number in -gt, -eq... -> validate with =~
#  Bad substitution                 run with sh or old Bash 3.2 -> ./script or bash
#
#  This script REPRODUCES each one in a temp folder, then shows the fix.
# =============================================================================

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1

show() {   # show TITLE CODE : run CODE in a fresh bash, print what it says
    printf '\n### %s\n' "$1"
    bash -c "$2" 2>&1 | sed -e "s|$dir/||g" -e 's/^/    /'
}

printf '#!/bin/bash\necho ok\n' > noexec.sh
show "Permission denied"            './noexec.sh'
show "  fix"                        'chmod +x noexec.sh && ./noexec.sh'

printf '#!/bin/bash\r\necho ok\r\n' > dos.sh; chmod +x dos.sh
show "bad interpreter (^M)"         './dos.sh'
show "  fix"                        "sed -i 's/\r\$//' dos.sh && ./dos.sh"

show "command not found (spaces around =)"  'name = Amine'
show "command not found (missing ./)"       'noexec.sh'
show "unbound variable"             'set -u; echo "$nmae"'
show "  fix"                        'set -u; echo "${nmae:-default}"'

printf 'if true; then\n  echo hi\n' > nofi.sh
show "unexpected end of file"       'bash -n nofi.sh'

show "[amine: command not found"    'name=amine; [$name == amine] && echo ok'
show "  fix"                        'name=amine; [[ $name == amine ]] && echo ok'

show "unary operator expected"      'empty=; [ $empty -gt 0 ]'
show "  fix"                        'empty=; [[ ${empty:-0} -gt 0 ]] || echo "not > 0"'

show "integer expected"             'v=12abc; [ "$v" -gt 5 ]'
show "  fix"                        'v=12abc; [[ $v =~ ^[0-9]+$ ]] || echo "not a number: $v"'

printf 's=abc; echo "${s^^}"\n' > bashism.sh
if command -v dash > /dev/null; then
    show "Bad substitution (run with sh/dash)"  'dash bashism.sh'
fi
show "  fix: run it with bash"      'bash bashism.sh'

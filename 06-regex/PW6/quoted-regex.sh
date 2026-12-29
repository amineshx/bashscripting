#!/bin/bash
# PW6 – 6: [[ abc =~ "a.c" ]] vs [[ abc =~ a.c ]]
[[ abc =~ "a.c" ]] && echo "quoted: match" || echo "quoted: no match"
[[ abc =~ a.c ]]   && echo "unquoted: match" || echo "unquoted: no match"
# EXPLANATION: quotes make the right side LITERAL TEXT. "a.c" looks for the
# three characters a . c, and abc has no dot. Unquoted, . means "any char".

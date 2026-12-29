# 06 · Regular expressions (slides 39–46, TP 6 = slide 47)

|            File                 |                 Concept                              |
|---------------------------------|------------------------------------------------------|
| `01-match-basics.sh`            | `=~`, "contains" vs `^…$`, exit status 0/1/2          |
| `02-building-blocks.sh`         | `. [abc] [^…] [[:digit:]] * + ? {n,m} ( ) \|`         |
| `03-quoting-regex.sh`           | never quote the regex, regex in a variable, mixing   |
| `04-bash-rematch.sh`            | `BASH_REMATCH[0..n]`, copy it right away              |
| `05-greedy-all-matches.sh`      | greedy `.*` vs `[^>]*`, loop for every match         |
| `06-validate-glob-vs-regex.sh`  | reusable patterns, shape vs meaning, `nocasematch`   |
| `07-grep-sed.sh`                | `grep -Eo -i -v -c -q`, `sed -E` with `\1 \2`        |
| `PW6/`                          | Solutions to TP 6                                    |

## Rules
1. Keep the regex in a variable: `re='^…$'; [[ $x =~ $re ]]` (no quotes on `$re`).
2. Anchor with `^ … $` to test the **whole** text.
3. Copy `BASH_REMATCH` right away: the next `=~` overwrites it.
4. A regex checks the **shape**; check ranges after with `(( ))`.
5. Need every match in a file? `grep -Eo`.

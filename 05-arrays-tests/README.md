# 05 · Arrays & tests (slides 33–38, TP 5 = slide 48)

|          File            |                      Concept                           |
|--------------------------|--------------------------------------------------------|
| `01-indexed-arrays.sh`   | `a=(…)`, `[0]`, `[-1]`, `"${a[@]}"`, `${#a[@]}`         |
| `02-array-changes.sh`    | `+=`, slice, `unset`, `"${!a[@]}"`, `mapfile -t`        |
| `03-assoc-arrays.sh`     | `declare -A`, keys, `-v`, `declare -p`, counting        |
| `04-tests-exit-status.sh`| exit status, `$?`, `[[ ]]` vs `[ ]`, required spaces    |
| `05-file-string-tests.sh`| `-e -f -d -r -s -L -nt`, `-z -n -v`, `==` pattern       |
| `06-numbers-combine.sh`  | `-eq -lt…` vs `(( ))`, `&& || !`, text trap, decimals   |
| `PW5/`                   | Solutions to TP 5                                      |

## Cheat sheet
| Write                    | Meaning                                  |
|--------------------------|------------------------------------------|
| `"${a[@]}"`              | every element, each one a separate word  |
| `"${!a[@]}"`             | indexes (or keys of `declare -A`)        |
| `${#a[@]}`               | number of elements                       |
| `a+=("x")`               | append                                   |
| `mapfile -t a < f`       | file → array, one line per element       |
| `[[ -v m[key] ]]`        | key exists                               |
| `[[ $s == *.gz ]]`       | glob pattern (unquoted right side)       |
| `(( n > 10 ))`           | number comparison                        |
| `[[ 10 < 9 ]]`           | **text** comparison: true!               |

# 03 · Strings in depth (slides 17–24)

Everything here is done with `${ }` only: no `sed`, `cut` or `awk`.

| File                          |                         Concept                                 |
|-------------------------------|-----------------------------------------------------------------|
| `01-length-substrings.sh`     | `${#s}`, `${s:pos:len}`, negative positions, the `${s:-3}` trap |
| `02-prefix-suffix.sh`         | `#  ##  %  %%`, basename/dirname without programs               |
| `03-search-replace.sh`        | `/  //  /#  /%`, delete, globs, `&` (5.2+)                      |
| `04-case.sh`                  | `^ ^^ , ,, ~~`, `declare -u/-l`, case-insensitive compare       |
| `05-defaults-alternatives.sh` | `:-  -  :=  :+  :?`                                             |
| `06-split-join.sh`            | `IFS=, read`, `read -a`, `"${a[*]}"` join, trim, char loop      |
| `07-array-operations.sh`      | ops on `"${arr[@]}"`, safe bulk rename                          |
| `PW3/`                        | Solutions to PW3                                                |

## Cheat sheet  (p=/home/a/report.final.tar.gz)
| Expr       | Result              | Meaning        |
|------------|---------------------|----------------|
| `${p##*/}` | report.final.tar.gz | basename       |
| `${p%/*}`  | /home/a             | dirname        |
| `${p##*.}` | gz                  | last extension |
| `${f%.*}`  | report.final.tar    | drop last ext  | 
| `${f%%.*}` | report              | drop all ext   |

`#` = start, `%` = end · one sign = shortest, two = longest ·
`/` = once, `//` = all · `:` in `:-` = "unset **or empty**".

# PW1 – exercise 2: the two classic errors

```bash
chmod -x hello.sh     # remove execute permission
./hello.sh
# bash: ./hello.sh: Permission denied
#   -> the file is not executable. Fix: chmod +x hello.sh
#      (or bypass it: bash hello.sh  -> bash reads the file, no x needed)

chmod +x hello.sh
hello.sh
# bash: hello.sh: command not found
#   -> without ./ bash only searches the folders in $PATH,
#      and the current folder is not one of them. Fix: ./hello.sh
```

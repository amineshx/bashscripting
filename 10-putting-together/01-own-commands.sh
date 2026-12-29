#!/bin/bash
# =============================================================================
# 01-own-commands.sh  —  Slide 68: your own commands: alias, function, script
# =============================================================================
#
#  ALIAS           a short name for a FIXED command. Lives in ~/.bashrc.
#                    alias ll="ls -alF"
#                  type ll   shows what it is      \ll   skips the alias
#                  Aliases are OFF inside scripts: never rely on them there.
#
#  FUNCTION        when you need ARGUMENTS or LOGIC. Also in ~/.bashrc.
#                    mkcd() { mkdir -p "$1" && cd "$1" || return; }
#                  Runs in YOUR shell, so it can cd or set variables
#                  (a script cannot: it runs in a child process).
#
#  SCRIPT IN PATH  for anything longer.
#                    mkdir -p ~/.local/bin
#                    cp status.sh ~/.local/bin/status && chmod +x ~/.local/bin/status
#                    status            <- no ./, no .sh, no sudo
#                  command -v status   shows which file runs.
#                  (~/.local/bin is in PATH on most distributions; if not,
#                   add  export PATH="$HOME/.local/bin:$PATH"  to ~/.bashrc)
#
#  Reload the config in the open terminal:  source ~/.bashrc
#  On macOS (zsh) the file is ~/.zshrc.
#
#  This demo shows the difference between a script and a function for cd.
#  The lines to put in ~/.bashrc are in bashrc-snippet.sh.
# =============================================================================

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

echo "--- a SCRIPT cannot change your folder"
cat > "$dir/mkcd-script" <<'EOF'
#!/bin/bash
mkdir -p "$1" && cd "$1" && echo "  inside the script: $PWD"
EOF
chmod +x "$dir/mkcd-script"
cd "$dir"
./mkcd-script project-a
echo "  after the script:  $PWD   <- unchanged"

echo "--- a FUNCTION can"
mkcd() {
    mkdir -p "$1" && cd "$1" || return
}
mkcd project-b
echo "  after the function: $PWD"

echo "--- what is each name?"
type mkcd | head -1
type -t ls cd mkcd
echo "  bash is at: $(command -v bash)"

# =============================================================================
# bashrc-snippet.sh  —  Slide 68: lines to COPY into ~/.bashrc
# =============================================================================
#  Then:  source ~/.bashrc     (or open a new terminal)
#  Test without editing ~/.bashrc:   source ./bashrc-snippet.sh
# =============================================================================

# --- aliases: fixed commands
alias ll='ls -alF'
alias ..='cd ..'
alias ports='ss -tulpn'
alias grep='grep --color=auto'

# --- functions: arguments or logic
mkcd() {                         # make a folder and go into it
    mkdir -p "$1" && cd "$1" || return
}

extract() {                      # extract any archive
    case $1 in
        *.tar.gz | *.tgz) tar xzf "$1" ;;
        *.tar.xz)         tar xJf "$1" ;;
        *.zip)            unzip "$1"   ;;
        *) echo "extract: unknown format: $1" >&2; return 1 ;;
    esac
}

# --- your own scripts
[[ -d $HOME/.local/bin && :$PATH: != *":$HOME/.local/bin:"* ]] && PATH="$HOME/.local/bin:$PATH"

# System-wide Bash configuration: Fedora/Bazzite and CachyOS use different paths.
if [ -r /etc/bashrc ]; then
    . /etc/bashrc
elif [ -r /etc/bash/bashrc ]; then
    . /etc/bash/bashrc
fi

if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

alias ls='ls --color=auto'
alias l='ls -lrt'
if command -v eza >/dev/null 2>&1; then
    alias ll='eza -lr -snew'
else
    alias ll='ls -lah'
fi
alias ..='cd ..'             # 1 directory up
alias ...='cd ../..'         # 2 directories up
alias ....='cd ../../..'     # 3 directories up
alias .....='cd ../../../..' # 4 directories up
alias ......='cd ../../../../..' # 5 directories u
alias cp='cp -ivr'
alias rm='rm -I'
alias mv='mv -i'
alias p="ps aux | grep "

# Alternative eza layouts can be enabled instead of the ll alias above:
# alias ls='eza --group-directories-first --icons'
# alias ll='eza -la --group-directories-first --icons --git'
# alias lt='eza --tree --level=2 --icons'
# export MANPAGER="sh -c 'col -bx | bat -l man -p"

if [[ ${EUID} == 0 ]] ; then
    PS1='\[\033[01;31m\]\h\[\033[01;34m\] \W \$\[\033[00m\] '
else
    PS1='\[$(tput setaf 49)\]\u\[$(tput setaf 69)\]@\[$(tput setaf 202)\]\h \[$(tput setaf 91)\]\w   \[$(tput sgr0)\]$ '
fi

# Variables
export HISTSIZE='10000'
export HISTFILESIZE='10000'
export EDITOR='vim'

export LESS_TERMCAP_mb=$'\e[1;32m'
export LESS_TERMCAP_md=$'\e[1;32m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_so=$'\e[01;33m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[1;4;31m'

# Optional legacy Bash key bindings; the file is not required.
if [ -r "$HOME/.config/key-bindings.bash" ]; then
    source "$HOME/.config/key-bindings.bash"
fi

# Optional Bashline integration.
if [ -r "$HOME/git/ble.sh/out/ble.sh" ]; then
    source "$HOME/git/ble.sh/out/ble.sh"
fi

# Initialize fzf for Bash dynamically when fzf is installed.
if command -v fzf >/dev/null 2>&1; then
    eval "$(fzf --bash)"
fi

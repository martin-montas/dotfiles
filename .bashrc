#
# ~/.bashrc
#
# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/bin:/usr/local/bin:$PATH
export PATH="$HOME/.cargo/bin:$HOME/.local/bin:$PATH"
export PATH=$HOME/.cargo/bin:$PATH
export GOPATH=~/go/
export PATH=$PATH:$GOPATH/bin
export PATH=$PATH:~/.dotbare

export TERM=xterm-256color
export KUBECONFIG=$HOME/.kube/config
export EDITOR='nvim'
export DOTBARE_TREE="$HOME/dotfiles"
export MOZ_ENABLE_WAYLAND=1
export SDL_VIDEODRIVER=wayland

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias tm='tmux'
alias ts='tailscale'
PS1='[\u@\h \W]\$ '
set -o vi
bind '"\C-l":"clear\n"'

alias vim='nvim'
alias v='nvim'
alias vi='nvim'
alias ts='tailscale'
alias code='zed'
alias tm='tmux'

alias ts='tailscale'
alias ll='eza --icons -l'    # long list
alias l='eza --icons -la'    # show hidden files
alias ls='eza --icons'    # show hidden files
alias lt='eza -T --icons'                               # tree view
alias dotbare="$HOME/.dotbare/dotbare"

fn() { ${EDITOR:-nvim} $(rg -n '.*' "$HOME/personal/slipbox" | fzf --layout=reverse --height 50% --ansi | sed -E 's/(.*):([]+):.*/\1 +\2/g'); }

alias gs='git status'

alias db='dotbare'

paste_from_clipboard() { LBUFFER+=$(wl-paste); }

export XDG_CURRENT_DESKTOP=sway
XDG_SESSION_TYPE=wayland
# export LS_COLORS="di=38;2;135;206;250"
export DOTBARE_DIR="$HOME/.dotfiles.git"
export DOTBARE_TREE="$HOME"
export DOTBARE_DIR="$HOME/.cfg"
export DOTBARE_TREE="$HOME"
export DOTBARE_DIR="$HOME/.cfg"
export DOTBARE_TREE="$HOME"
eval "$(zoxide init bash)"

# Bash completion
if [[ -r /usr/share/bash-completion/bash_completion ]]; then
    source /usr/share/bash-completion/bash_completion
fi


alias dotbare='git --git-dir=$DOTBARE_DIR --work-tree=$DOTBARE_TREE'
# Ctrl+[ in Ghostty: switch to Vim command mode
alias db="dotbare"
# eval "$(starship init bash)"
[ -f "/home/william/.ghcup/env" ] && . "/home/william/.ghcup/env" # ghcup-env
fastfetch
export PATH="$HOME/bin:$PATH"


. "$HOME/.atuin/bin/env"

eval "$(atuin init bash)"

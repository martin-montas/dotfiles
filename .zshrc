# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/bin:/usr/local/bin:$PATH
export PATH="$HOME/.cargo/bin:$HOME/.local/bin:$PATH"
export PATH=$HOME/.cargo/bin:$PATH
export GOPATH=~/go/
export PATH=$PATH:$GOPATH/bin
export PATH=$PATH:~/.dotbare
export KEYTIMEOUT=5

# colorized man pages
export LESS_TERMCAP_mb=$'\e[1;31m'
export LESS_TERMCAP_md=$'\e[1;31m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_so=$'\e[1;33;44m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[4;1;32m'
export LESS_TERMCAP_mr=$'\e[7m'
export LESS_TERMCAP_mh=$'\e[2m'
export LESS_TERMCAP_ZN=$'\e[74m'
export LESS_TERMCAP_ZV=$'\e[75m'
export LESS_TERMCAP_ZO=$'\e[73m'
export LESS_TERMCAP_ZW=$'\e[75m'
export MANPAGER='less'


# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export TERM=xterm-256color
export KUBECONFIG=$HOME/.kube/config
export EDITOR='nvim'
export DOTBARE_TREE="$HOME/dotfiles"
export MOZ_ENABLE_WAYLAND=1
export SDL_VIDEODRIVER=wayland
export LS_COLORS="di=94"
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="rixius"
# ZSH_THEME="dallas"


eval "$(zoxide init zsh)"
plugins=( git systemd ufw ansible zoxide )

source $ZSH/oh-my-zsh.sh
#ZSH_THEME="afowler"

PROMPT='>_ 💻🌐︎ %n %~ '

bindkey -v
KEYTIMEOUT=5
source ~/.dotbare/dotbare.plugin.zsh
# Initialize zoxide for Zsh
# User configuration
ZSH_AUTOSUGGEST_STRATEGY=(history)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"

# the 2 are for ghostty
export XDG_RUNTIME_DIR="/run/user/$(id -u)"
export DBUS_SESSION_BUS_ADDRESS="unix:path=${XDG_RUNTIME_DIR}/bus"

alias vim='nvim'
alias v='nvim'
alias vi='nvim'
alias ts='tailscale'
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
zle -N paste_from_clipboard
bindkey -M viins '^[' vi-cmd-mode
bindkey -M viins '^O' paste_from_clipboard
bindkey -M viins '^R' history-incremental-search-backward
export XDG_CURRENT_DESKTOP=sway
XDG_SESSION_TYPE=wayland
#eval "$(oh-my-posh init zsh)"
#eval "$(oh-my-posh init zsh --config ~/.cache/oh-my-posh/themes/cinnamon.omp.json)"
# export LS_COLORS="di=38;2;135;206;250"
export DOTBARE_DIR="$HOME/.dotfiles.git"
export DOTBARE_TREE="$HOME"
export DOTBARE_DIR="$HOME/.cfg"
export DOTBARE_TREE="$HOME"
export DOTBARE_DIR="$HOME/.cfg"
export DOTBARE_TREE="$HOME"
source ~/.dotbare/dotbare.plugin.zsh
alias dotbare='git --git-dir=$DOTBARE_DIR --work-tree=$DOTBARE_TREE'


alias db="dotbare"
# eval "$(starship init zsh)"
[ -f "/home/william/.ghcup/env" ] && . "/home/william/.ghcup/env" # ghcup-env
# fastfetch
export PATH="$HOME/bin:$PATH"

alias r2="TERM=xterm-256color r2"
bindkey -M viins '^[' vi-cmd-mode

# Autosuggestions (inline history)
ZSH_AUTOSUGGEST_STRATEGY=(history)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

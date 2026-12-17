# ~/.config/zsh/aliases.zsh

# Eza
alias ls='eza --icons auto'
alias ll='eza -lh --icons --git'
alias la='eza -lah --icons auto --git'
alias tree='eza --tree --icons auto'
compdef eza=ls               # reuse ls completions

# Bat
command -v bat >/dev/null 2>&1 && alias cat='bat'

# Ripgrep and diff
command -v rg >/dev/null 2>&1 && alias grep='rg --color=auto'
alias diff='diff --color=auto'
alias df='df -h'
# - jumps to prev dir, -- means "end of options" 
# used when ref to things starting with -
alias -- -='cd -'

# Stuff
alias vim='nvim'
alias activate='source .venv/bin/activate; which python3'

# Git
# -F quits if the output fits one screen, -X leaves it on screen after exit
alias glog='PAGER="less -F -X" git log'
alias gadog='PAGER="less -F -X" git log --all --decorate --oneline --graph'

# Funky Chair
alias pokefetch='pokeget random --hide-name | fastfetch --file-raw -'

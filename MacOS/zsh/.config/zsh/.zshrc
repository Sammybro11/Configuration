# ~/.config/zsh/.zshrc

# History
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=20000
SAVEHIST=20000
[[ -d "${HISTFILE:h}" ]] || mkdir -p "${HISTFILE:h}"

# Shared History with Duplicates without timestamps
setopt APPEND_HISTORY
# From zsh docs: https://zsh.sourceforge.io/Doc/Release/Options.html
# This option both imports new commands from the history file, and also causes your typed commands to
# be appended to the history file (the latter is like specifying INC_APPEND_HISTORY,
# which should be turned off if this option is in effect). The history lines are also output with timestamps 
# ala EXTENDED_HISTORY (which makes it easier to find the spot where we left off reading the file after it gets re-written).
setopt INC_APPEND_HISTORY
# setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS

# Shell
setopt AUTOCD                  # a bare directory name changes into it
setopt NOBEEP
setopt NUMERIC_GLOB_SORT       # file10 sorts after file9

# Completion
autoload -Uz compinit
[[ -d "$XDG_CACHE_HOME/zsh" ]] || mkdir -p "$XDG_CACHE_HOME/zsh"
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'   # case-insensitive

# Modules
source "$ZDOTDIR/aliases.zsh"
source "$ZDOTDIR/bindings.zsh"
source "$ZDOTDIR/plugins.zsh"
source "$ZDOTDIR/prompt.zsh"
source "$ZDOTDIR/tools.zsh"

# Local Overrides
[[ -r "$ZDOTDIR/local.zsh" ]] && source "$ZDOTDIR/local.zsh"

# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

path=("${HOME}/.juliaup/bin" $path)
export PATH
# Tab completion for juliaup and julia channel selection
[ -f "${HOME}/.julia/juliaup/completions/zsh.zsh" ] && source "${HOME}/.julia/juliaup/completions/zsh.zsh"

# <<< juliaup initialize <<<

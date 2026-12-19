# ~/.config/zsh/tools.zsh

# zoxide as cd
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init --cmd cd --hook prompt zsh)"

# fuzzy finder
export FZF_DEFAULT_COMMAND='fd --type f --hidden --strip-cwd-prefix'
export FZF_DEFAULT_OPTS='
  --height=60%
  --layout=reverse
  --border=rounded
  --prompt="  "
  --pointer="  "
'

# Source fzf zsh shortcuts
command -v fzf >/dev/null 2>&1 && source <(fzf --zsh)

# Lean
[[ -d "$HOME/.elan/bin" ]] && path=("$HOME/.elan/bin" $path)

# Worktrunk
command -v wt >/dev/null 2>&1 && eval "$(wt config shell init zsh)"

# Tuxedo
export TODO_DIR="$HOME/Documents/todo"
export TODO_FILE="$TODO_DIR/todo.txt"
export DONE_FILE="$TODO_DIR/done.txt"

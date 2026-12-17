# ~/.config/zsh/plugins.zsh

# Cloned here on first launch
ZPLUGINDIR="${ZDOTDIR:-$HOME/.config/zsh}/plugins"
[[ -d "$ZPLUGINDIR" ]] || mkdir -p "$ZPLUGINDIR"

# Repositories
plugins=(
  https://github.com/zsh-users/zsh-autosuggestions
  https://github.com/zsh-users/zsh-history-substring-search
  https://github.com/jeffreytse/zsh-vi-mode
  https://github.com/zdharma-continuum/fast-syntax-highlighting
)

for url in $plugins; do
  name=${url:t}
  [[ -d "$ZPLUGINDIR/$name" ]] || git clone --depth=1 "$url" "$ZPLUGINDIR/$name"
done
unset plugins url name

# Load order: vi-mode before fast-syntax-highlighting
source "$ZPLUGINDIR/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"
source "$ZPLUGINDIR/zsh-history-substring-search/zsh-history-substring-search.plugin.zsh"
source "$ZPLUGINDIR/zsh-vi-mode/zsh-vi-mode.plugin.zsh"
source "$ZPLUGINDIR/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#a89984'

# Pull every plugin
zplugin-update() {
  local dir
  for dir in "$ZPLUGINDIR"/*(/N); do
    print -P "%F{cyan}Updating ${dir:t}…%f"
    git -C "$dir" pull --ff-only
  done
}
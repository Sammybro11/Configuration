# ~/.config/zsh/bindings.zsh

# zsh-vi-mode resets keymaps when it loads
ZVM_INSERT_MODE_CURSOR=$ZVM_CURSOR_BEAM
ZVM_NORMAL_MODE_CURSOR=$ZVM_CURSOR_BLOCK
ZVM_VISUAL_MODE_CURSOR=$ZVM_CURSOR_BLOCK

ZVM_VI_HIGHLIGHT_BACKGROUND=none
ZVM_VI_HIGHLIGHT_FOREGROUND=none
ZVM_VI_HIGHLIGHT_EXTRASTYLE=none

# Hook for zsh-vi-mode
zvm_after_init() {
  # Word motion
  bindkey '^[[1;5C' forward-word
  bindkey '^[[1;5D' backward-word

  # History by substring
  bindkey '^[[A' history-substring-search-up
  bindkey '^[[B' history-substring-search-down

  # Autosuggest toggle
  bindkey '^\' autosuggest-toggle
}

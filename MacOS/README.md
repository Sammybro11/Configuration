# Setup

## Homebrew
Packages installed
```zsh
brew install \
zsh neovim eza bat fd fzf zoxide starship ripgrep \
git git-lfs worktrunk \
tuxedo \
--cask zed \
--cask flashspace \
```

## Zsh
Set zsh as default terminal and make required dirs.
```zsh
chsh -s $(which zsh)
mkdir -p ~/.local/state/zsh   # history
mkdir -p ~/.cache/zsh         # completion cache
```

## Setup
Use stow in MacOS or NixOS directory
```zsh
stow -t ~ .
```
No need for target flag afterwards (managed in `~/.stowrc`)


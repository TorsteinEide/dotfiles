#!/bin/sh
ask() {
  read -p "$1 [y/n]: " yn
  case $yn in
  [Yy]*) return 0 ;; # Yes
  *) return 1 ;;     # No
  esac
}

# Create symbolic links for configuration
mkdir -p ~/.config
ask "Install Homebrew?" && /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
ask "Install packages from the Brewfile?" && brew bundle --file Brewfile

[ ! -e ~/.config/aerospace.toml ] && ln -s "$(pwd)/aerospace/.aerospace.toml" ~/.aerospace.toml
[ ! -e ~/.config/nvim ] && ln -s "$(pwd)/nvim" ~/.config/nvim
[ ! -e ~/.config/sketchybar/ ] && ln -s "$(pwd)/sketchybar" ~/.config/sketchybar/
[ ! -e ~/.config/borders/ ] && ln -s "$(pwd)/borders" ~/.config/borders/
[ ! -e ~/.config/tmux/ ] && ln -s "$(pwd)/tmux" ~/.config/tmux/
[ ! -e ~/Library/Application\ Support/com.mitchellh.ghostty/config ] &&
  ln -s "$(pwd)/ghostty/config" ~/Library/Application\ Support/com.mitchellh.ghostty/config

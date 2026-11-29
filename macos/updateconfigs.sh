#!/bin/sh

mkdir -p ~/.config
mkdir -p ~/Library/Application\ Support/com.mitchellh.ghostty

echo "UPDATING SYMLINKS"
ln -sfn "$(pwd)/aerospace/.aerospace.toml" ~/.aerospace.toml
echo "aerospace updated"
ln -sfn "$(pwd)/nvim" ~/.config/nvim
echo "nvim updated"
ln -sfn "$(pwd)/sketchybar" ~/.config/sketchybar
echo "sketchybar updated"
ln -sfn "$(pwd)/borders" ~/.config/borders
echo "borders updated"
ln -sfn "$(pwd)/tmux" ~/.config/tmux
echo "tmux updated"
ln -sfn "$(pwd)/ghostty/config" ~/Library/Application\ Support/com.mitchellh.ghostty/config
echo "wallpapers updated"
ln -sfn "$(pwd)/themes/wallpapers" ~/.config/wallpapers
echo "ghostty config updated"

#!/bin/sh

CONFIG_DIR="$HOME/.config/macos"
THEMES_DIR="$CONFIG_DIR/themes"

CURRENT_THEME=$(basename "$(readlink "$CONFIG_DIR/theme.sh")" .sh)
CURRENT_THEME=${CURRENT_THEME:-None}

change_wallpaper() {
    osascript - "$1" <<'APPLESCRIPT'
on run argv
    tell application "System Events"
        set picture of every desktop to POSIX file (item 1 of argv)
    end tell
end run
APPLESCRIPT
}

THEME=$(for file in "$THEMES_DIR"/*.sh; do
    [ -f "$file" ] && basename "$file" .sh
done | sort | fzf \
    --prompt="Select theme > " \
    --header="Active theme: $CURRENT_THEME" \
    --height=40% \
    --layout=reverse \
    --border)

[ -z "$THEME" ] && exit 0

ln -sfn "$THEMES_DIR/$THEME.sh" "$CONFIG_DIR/theme.sh" || exit 1

#reload sketchybar
sketchybar --reload

#reload borders
borders active_color="$ACTIVE_BORDER_COLOR" \
        inactive_color="$INACTIVE_BORDER_COLOR"

#set new wallpaper
if [ -n "$WALLPAPER" ] && [ -f "$WALLPAPER" ]; then
    change_wallpaper "$WALLPAPER"
fi

echo "Switched theme to $THEME"

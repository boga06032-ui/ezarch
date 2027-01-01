#!/usr/bin/env bash
set -e

mount -o remount,size=2G /run/archiso/cowspace

pacman -Sy --needed --noconfirm niri firefox alacritty fish ttf-dejavu

mkdir -p ~/.config/niri
cat > ~/.config/niri/config.kdl << 'EOF'
spawn-at-startup "firefox"
spawn-at-startup "alacritty" "-e" "fish"

binds {
    Mod+T { spawn "alacritty" "-e" "fish"; }
    Mod+Q { close-window; }
    Mod+Left { focus-column-left; }
    Mod+Right { focus-column-right; }
    Mod+Shift+E { quit; }
}
EOF

exec niri-session

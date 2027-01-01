#!/usr/bin/env bash
set -e

mount -o remount,size=2G /run/archiso/cowspace

pacman -Sy --needed --noconfirm sway alacritty firefox fish

mkdir -p ~/.config/sway
cp /etc/sway/config ~/.config/sway/config
cat >> ~/.config/sway/config << 'EOF'

set $term alacritty -e fish
bindsym --no-warn $mod+Return exec $term
exec alacritty -e fish
exec firefox
EOF

exec sway

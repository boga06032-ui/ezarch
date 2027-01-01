#!/usr/bin/env bash
set -e

mount -o remount,size=2G /run/archiso/cowspace

pacman -Sy --needed --noconfirm sway alacritty firefox fish

mkdir -p ~/.config/sway
cp /etc/sway/config ~/.config/sway/config
cat >> ~/.config/sway/config << 'EOF'

set $term alacritty -e fish -C cd
bindsym --no-warn $mod+Return exec $term
exec $term
exec firefox https://wiki.archlinux.org/title/Installation_guide https://www.youtube.com https://claude.ai https://chatgpt.com
EOF

exec sway

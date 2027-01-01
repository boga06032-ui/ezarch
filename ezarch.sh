#!/usr/bin/env bash
set -e

mount -o remount,size=2G /run/archiso/cowspace

pacman -Sy --needed --noconfirm sway alacritty librewolf fish \
  pipewire pipewire-pulse pipewire-jack wireplumber

mkdir -p ~/.config/sway
cp /etc/sway/config ~/.config/sway/config
cat >> ~/.config/sway/config << 'EOF'

exec systemctl --user start pipewire pipewire-pulse wireplumber
exec alacritty -e fish -C cd
exec librewolf https://wiki.archlinux.org/title/Installation_guide https://www.youtube.com https://claude.ai https://chatgpt.com
EOF

exec sway

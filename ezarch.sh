#!/usr/bin/env bash
set -e

mount -o remount,size=2G /run/archiso/cowspace

pacman -Sy --needed --noconfirm sway alacritty fish tmux librewolf \
  pipewire pipewire-pulse pipewire-jack wireplumber libpulse

# fish as the default shell
chsh -s /usr/bin/fish
export SHELL=/usr/bin/fish
echo 'set -g default-shell /usr/bin/fish' > ~/.tmux.conf

mkdir -p ~/.config/sway
cp /etc/sway/config ~/.config/sway/config
cat >> ~/.config/sway/config << 'EOF'

set $term alacritty -e tmux new-session fish -C cd
bindsym --no-warn $mod+Return exec $term

exec pipewire
exec pipewire-pulse
exec wireplumber

exec $term
exec librewolf https://wiki.archlinux.org/title/Installation_guide https://www.youtube.com https://claude.ai https://chatgpt.com

bindsym --no-warn --locked XF86AudioRaiseVolume exec wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+
bindsym --no-warn --locked XF86AudioLowerVolume exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
bindsym --no-warn --locked XF86AudioMute exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
bindsym $mod+F12 exec wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+
bindsym $mod+F11 exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
bindsym $mod+F10 exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
EOF

exec sway

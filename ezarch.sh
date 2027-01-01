sudo mount -o remount,size=2G /run/archiso/cowspace
pacman -Sy niri
pacman -Sy firefox
pacman -Sy alacritty
pacman -Sy fish
niri-session
firefox
kitty
mkdir -p ~/.config/niri
cat > ~/.config/niri/config.kdl << 'EOF'
spawn-at-startup "firefox"
spawn-at-startup "alacritty" "-e" "fish"

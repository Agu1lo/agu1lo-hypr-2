echo "sure thing boss" 

sudo pacman -Sy fastfetch fuzzel hyprland kitty waybar hyprpaper vim swaybg sddm

mkdir ~/.rice 

cp -r fastfetch ~/.config
cp -r fuzzel ~/.config
cp -r hypr ~/.config
cp -r kitty ~/.config
cp -r waybar ~/.config

cp -r  wallpapers ~/.rice

sudo systemctl enable --now sddm 

echo "all done :)"

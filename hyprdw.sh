echo "sure thing boss" 

sudo pacman -Sy fastfetch nautilus fuzzel hyprland kitty waybar hyprpaper vim sddmfish wayland base-devel sudo playerctl pamixer brightnessctl


mkdir ~/.rice 

cp -r fastfetch ~/.config
cp -r fuzzel ~/.config
cp -r hypr ~/.config
cp -r kitty ~/.config
cp -r waybar ~/.config

cp -r  wallpapers ~/.rice




chsh -s "$(command -v fish)"

sudo git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si

sudo systemctl enable --now sddm 


fastfetch


echo "all done :)"

echo "sure thing boss" 

sudo pacman -Sy fastfetch nautilus fuzzel hyprland kitty waybar hyprpaper vim sddm fish wayland base-devel sudo playerctl pamixer brightnessctl

git clone https://github.com/CachyOS/cachyos-fish-config


mkdir ~/.rice 


cp -r fastfetch ~/.config
cp -r fuzzel ~/.config
cp -r hypr ~/.config
cp -r kitty ~/.config
cp -r waybar ~/.config
cp -r fish ~/.config
cp -r cachyos-fish-config ~/.config/fish

cp -r  wallpapers ~/.rice




chsh -s "$(command -v fish)"

sudo git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si

sudo systemctl enable --now sddm 

echo fish_promt.txt

fastfetch


echo "all done :)"

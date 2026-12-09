echo "apps, here they come"

sudo pacman -Syu firefox steam flatpak gimp vlc gwenview librewolf qt6-svg qt6-virtualkeyboard qt6-multimedia qt6-imageformats

yay -S spotify spicetif sddm-silent-theme

flatpak install flathub com.rtosta.zapzap

sudo chmod a+wr /opt/spotify
sudo chmod a+wr /opt/spotify/Apps -R

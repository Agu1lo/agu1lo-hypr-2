echo "apps, here they come"

sudo pacman -Syu firefox steam flatpak gimp vlc gwenview librewolf qt6-svg qt6-virtualkeyboard qt6-multimedia qt6-imageformat obsidian kdeconnect libreoffice-still unzip

yay -S spotify spicetify sddm-silent-theme

flatpak install flathub com.rtosta.zapzap

sudo chmod a+wr /opt/spotify
sudo chmod a+wr /opt/spotify/Apps -R

curl -fsSL https://raw.githubusercontent.com/spicetify/marketplace/main/resources/install.sh | sh

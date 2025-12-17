sudo dnf update -y
sudo dnf install https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm -y
sudo dnf install https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm -y
sudo dnf copr enable wojnilowicz/ungoogled-chromium -y
sudo dnf copr enable solopasha/hyprland -y
sudo dnf copr enable heus-sueh/packages -y
curl -fsSL https://repo.librewolf.net/librewolf.repo | pkexec tee /etc/yum.repos.d/librewolf.repo
sudo dnf install dnf-plugins-core -y
sudo dnf-3 config-manager --add-repo https://download.docker.com/linux/fedora/docker-ce.repo -y
sudo dnf install flatpak
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

sudo dnf install stow
stow .

sudo dnf install akmod-nvidia iwlwifi* -y
sudo dnf install git nano curl wget btop nvtop cargo -y
sudo dnf install qt5ct qt6ct qt5-qtwayland qt6-qtwayland kvantum -y
sudo dnf install hyprland hyprpanel hypridle hyprlock hyprpolkitagent sddm swww waypaper rofi alacritty matugen swayimg mpv mpvpaper cava thunar -y
sh -c "$(curl -fsSL https://raw.githubusercontent.com/Snowy-Fluffy/zapret.installer/refs/heads/main/installer.sh)"
sudo dnf install librewolf ungoogled-chromium torbrowser-launcher -y
sudo dnf install lsd fzf bat duf dua -y

curl -s https://ohmyposh.dev/install.sh | bash -s

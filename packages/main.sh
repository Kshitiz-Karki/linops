#!/bin/bash

# *********************FEDORA POST INSTALL SCRIPTS - START*********************
# guide - https://techhut.tv/fedora-44-post-install-guide
# youtube - https://www.youtube.com/watch?v=Zu8A3_NflvA
sudo tee -a /etc/dnf/dnf.conf >/dev/null <<'EOF'
fastestmirror=True
max_parallel_downloads=4
EOF

sudo dnf update -y
sudo dnf install -y https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
#sudo dnf swap -y ffmpeg-free ffmpeg --allowerasing
#sudo dnf group upgrade -y multimedia
#sudo dnf group upgrade -y core

# install terra respository
# sudo dnf install -y --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release

# *********************FEDORA POST INSTALL SCRIPTS - END*********************

# *************************SYSTEM PAKAGES*************************
sys_pkgs=(
  #fwupd
  #flatpak
  papirus-icon-theme
)
sudo dnf install -y "${sys_pkgs[@]}"
# *************************CLI PAKAGES/DEV TOOLS*************************
sudo dnf copr enable -y atim/starship
sudo dnf copr enable -y lilay/topgrade
# sudo dnf copr enable -y jdxcode/mise
# neovim minimal
#sudo dnf install -y neovim python3-neovim
cli_dev_pkgs=(
  starship
  eza
  # fzf ripgrep fd neovim luarocks tree-sitter-cli # lazyvim - https://www.lazyvim.org/#%EF%B8%8F-requirements
  neovim tree-sitter-cli ripgrep # nvchad - https://nvchad.com/docs/quickstart/install
  bat
  btop fastfetch
  tldr
  trash-cli
  zoxide
  zsh
  rofi
  tmux
  topgrade
  # mise
  # aria2c
)
sudo dnf install -y "${cli_dev_pkgs[@]}"

printf "%b\n" "${YELLOW}Install bin - binary manager ...${RC}"
# install bin - binary manager (https://github.com/marcosnils/bin)
# usage example - https://github.com/marcosnils/bin#-commands-reference
cd ~/Downloads
curl -fsSL https://marcosnils.github.io/bin/install.sh | sh
#VERSION_BIN=$(gh release view --repo marcosnils/bin --json tagName --jq '.tagName | ltrimstr("v")')
#wget -qO bin "https://github.com/marcosnils/bin/releases/download/v${VERSION_BIN}/bin_${VERSION_BIN}_linux_amd64"
#chmod u+x bin
#./bin install github.com/marcosnils/bin
rm bin
#cd -

#install surge - TUI download manager
# bin install github.com/SurgeDM/Surge

# nerd fonts installer & updater
# https://github.com/getnf/getnf
curl -fsSL https://raw.githubusercontent.com/getnf/getnf/main/install.sh | bash
getnf -i Iosevka,IosevkaTerm,JetBrainsMono
# Inter font
sudo dnf install rsms-inter-fonts

# *****************************GUI PAKAGES*****************************
#brave browser
sudo dnf install -y dnf-plugins-core
sudo dnf config-manager addrepo --from-repofile=https://brave-browser-rpm-release.s3.brave.com/brave-browser.repo
gui_pkgs=(
  chromium-browser
  brave-origin
  foot
)
sudo dnf install -y "${gui_pkgs[@]}"

# editors
# terminal: fresh/evil-helix
# GUI: zed/vscode
## fresh
curl -fsSL https://raw.githubusercontent.com/sinelaw/fresh/refs/heads/master/scripts/install.sh | sh
## zed
curl -f https://zed.dev/install.sh | sh
## vscode

## helix/evil-helix
# helix modal editing differs from vim, which is a caveat because other editors like zed, vscode, fresh, ... use vim
# fix for helix grammar fetch issue: put below the top of .config/helix/languages.toml, https://github.com/helix-editor/helix/issues/15464
# use-grammars = { except = ["erlang", "templ", "kotlin", "vhdl", "gotmpl"] }
sudo dnf install helix
brew install evil-helix # automatic package update
# manual - no automatic updates
cd /opt
sudo curl -Lo helix.tar.gz https://github.com/usagi-flow/evil-helix/releases/download/release-<VERSION>/evil-helix-<ARCH>-<OS>.tar.gz
sudo tar -xf helix.tar.gz
cd /usr/local/bin
sudo ln -sv /opt/helix/hx .
## neovim


# install nwg-look
# 1. copr - https://copr.fedorainfracloud.org/coprs/tofik/nwg-shell/
# 2. terra - sudo dnf install nwg-look

#disable fedora flatpak, use flathib instead (fedora flatpak not pre-installed in sway spin)
# if command -v flatpak >/dev/null; then
#   flatpak remote-modify fedora --disable
# fi

#tailscale
curl -fsSL https://tailscale.com/install.sh | sh
# run below to add device
# sudo tailscale up
#install i3 window manager
sudo dnf install -y @i3

#enable flathub
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

#install flatpaks
flatpaks=(
  md.obsidian.Obsidian
  net.ankiweb.Anki
  org.gnome.World.PikaBackup
  #com.github.tchx84.Flatseal
  #com.rustdesk.RustDesk # for screen share and control using tailscale, needs i3 window manager
)
flatpak install --noninteractive flathub "${flatpaks[@]}"

#mangowm
sudo dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release
sudo dnf install mangowm
sudo dnf install xdg-desktop-portal xdg-desktop-portal-wlr xdg-desktop-portal-gtk
sudo dnf install noctalia
# https://mangowm.github.io/docs/wm/configuration/xdg-portals#gnome-keyring
sudo dnf install gnome-keyring
# Add the following to ~/.config/xdg-desktop-portal/mango-portals.conf:
[preferred]
default=gtk
org.freedesktop.impl.portal.ScreenCast=wlr
org.freedesktop.impl.portal.Screenshot=wlr
org.freedesktop.impl.portal.Secret=gnome-keyring
org.freedesktop.impl.portal.Inhibit=none

#homebrew (install directly on the host machine, use for packages that fedora/host OS does not ship natively)
# https://docs.brew.sh/Homebrew-on-Linux
sudo dnf group install development-tools
sudo dnf install procps-ng curl file
# https://brew.sh/
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# https://docs.brew.sh/Homebrew-on-Linux
echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> ~/.bashrc # Use ~/.zshrc instead of ~/.bashrc when zsh is your login shell.
# sanity check
brew install hello
brew doctor
brew list
brew install evil-helix

# distrobox (caveat: depending upon the app, more packages/dependencies may need to be installed (find the same from chatgpt or any other ai); host and guest shell (bash/zsh) configs mismatch)
sudo dnf install distrobox # dependency: podman / docker, podman is already installed in fedora 45
distrobox create --name ubuntu-lts --image ubuntu:26.04
distrobox enter ubuntu-lts
distrobox enter test -- command-to-execute # Execute a command in a distrobox
distrobox list
distrobox stop test
distrobox rm test
# https://computingforgeeks.com/install-distrobox-toolbox-fedora/
# Export apps and binaries to the Fedora host
distrobox enter ubuntu26 -- distrobox-export --app htop
distrobox-export --app <app-name>
distrobox enter ubuntu26 -- distrobox-export --bin /usr/bin/jq --export-path ~/.local/bin
# Remove an export
distrobox enter ubuntu26 -- distrobox-export --bin /usr/bin/jq --export-path ~/.local/bin --delete
distrobox enter ubuntu26 -- distrobox-export --app htop --delete

# freebuff ai
# docs:
#    https://docs.freebuff.page/install/
#    cli: https://docs.freebuff.page/cli/
#    github: https://github.com/CodebuffAI/freebuff
# download first the appimage from https://freebuff.com/app-builder
sudo dnf install -y fuse-libs
flatpak install it.mijorus.gearlever
# then move the appimage from the Downloads folder to the gearlever flatpak app

# linuxToys, https://github.com/psygreg/linuxtoys
sudo dnf copr enable psygreg/linuxtoys
sudo dnf install linuxtoys
# or curl -fsSL https://linux.toys/install.sh | bash

# cliamp
curl -fsSL https://cliamp.stream/install.sh | sh
# cliamp setup - for setting themes, etc

# omniroute
# install mise, then nodejs and npm
# https://mise.jdx.dev/installing-mise.html#shell-specific-installation-activation
curl -fsSL https://mise.run/zsh | sh
# adds activation to ${ZDOTDIR:-$HOME}/.zshrc
curl -fsSL https://mise.run/bash | sh
# adds activation to ~/.bashrc
curl -fsSL https://mise.run/fish | sh
# adds activation to ~/.config/fish/config.fish
mise use --global node@26 #use current nodejs lts version
# Install omniroute using npm
npm install -g omniroute


# freellmapi #https://github.com/tashfeenahmed/freellmapi
# install docker first - https://docs.docker.com/engine/install/fedora/#install-using-the-repository
printf 'ENCRYPTION_KEY=%s\nPORT=3001\n' \
  "$(openssl rand -hex 32)" > .env
sudo docker compose up -d
# check if freellmapi using docker is running
sudo docker compose ps

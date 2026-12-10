#!/bin/bash

set -e

clear

RC='\033[0m'
YELLOW='\033[33m'
GREEN='\033[32m'

export REPO_NAME="linops"
mkdir -p ~/Projects
export REPO_PATH="$HOME/Projects/$REPO_NAME"

rm -rf $REPO_PATH
git clone "git@github.com:Kshitiz-Karki/${REPO_NAME}.git" $REPO_PATH >/dev/null

#setup github projects
mkdir -p ~/Projects/github

printf "%b\n" "${YELLOW}Configure dotfiles using gnu stow ...${RC}"
mv ~/.bashrc ~/.bashrc.bkp
mv ~/.bash_profile ~/.bash_profile.bkp
sudo dnf install -y stow
git clone git@github.com:Kshitiz-Karki/dotfiles.git ~/dotfiles >/dev/null
cd ~/dotfiles
stow .

source ~/.bashrc

mkdir -p ~/.local/bin

printf "%b\n" "${YELLOW}Install packages ...${RC}"
source "$REPO_PATH/packages/main.sh"

printf "%b\n" "${YELLOW}Set zsh as the default shell for the current user ...${RC}"
sudo chsh -s $(command -v zsh) "$USER"

printf "%b\n" "${YELLOW}Apply papirus icon theme ...${RC}"
gsettings set org.gnome.desktop.interface icon-theme 'Papirus'

printf "%b\n" "${YELLOW}Set battery charge thresholds (40 - 80) ...${RC}"
#https://linuxconfig.org/how-to-set-battery-charge-thresholds-on-linux
echo 40 | sudo tee /sys/class/power_supply/BAT0/charge_start_threshold
echo 80 | sudo tee /sys/class/power_supply/BAT0/charge_stop_threshold

printf "%b\n" "${YELLOW}Set up utilities at ~/bin ...${RC}"
ln -s $REPO_PATH/utils ~/bin

printf "%b\n" "${YELLOW}Cleanup (remove unrequired packages) ...${RC}"
unreqd_pkgs=(
  #fedora-bookmarks
  gnome-software
)
sudo dnf remove -y "${unreqd_pkgs[@]}"
printf "%b\n" "${GREEN}Complete.${RC}"

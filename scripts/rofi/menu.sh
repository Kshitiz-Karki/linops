#!/bin/bash

TERMINAL=foot
BLUETUI=bluetui-v0.8.1
NMTUI=nmtui-go_0.2.7
SUPER=
SCRIPTS_PATH=~/Projects/linops/scripts
SCRIPTS_PATH_LAUNCHER=~/Projects/linops/scripts/rofi
# 󰃀
labels=(
  "  Niri keybinds             [ $SUPER    +     / ]"
  "  Web search / bangs        [ $SUPER + Ctrl + S ]"
  # "󰂯  Bluetooth                 [$SUPER + Alt + b]"
  # "  Audio                     [$SUPER + Alt + a]"
  # "  Wifi                      [$SUPER + Alt + w]"
  "  Projects                  [ $SUPER + Ctrl + P ]"
  "  Tmux sessions             [ $SUPER + Ctrl + T ]"
)

choice=$(
  printf '%s\n' "${labels[@]}" |
    rofi -dmenu -matching fuzzy -i -p "Choose" \
    -theme-str "window { width: 30%; height: 20%; }"
)

echo "choice: ${choice}"

case "${choice,,}" in
*search*) $SCRIPTS_PATH_LAUNCHER/web-search.sh ;;
*niri*) $SCRIPTS_PATH/niri/keybinds ;;
# *bluetooth*) pidof $BLUETUI || $TERMINAL --app-id=bluetui -e ~/.local/bin/$BLUETUI ;;
# *audio*) pidof wiremix || $TERMINAL --app-id=wiremix -e /usr/bin/wiremix ;;
# *wifi*) pidof $NMTUI || $TERMINAL --app-id=nmtui-go -e ~/.local/bin/$NMTUI ;;
*projects*) $SCRIPTS_PATH_LAUNCHER/tmux-projects ;;
*sessions*) $SCRIPTS_PATH_LAUNCHER/tmux-sessions ;;
esac
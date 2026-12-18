#!/bin/bash

# TERMINAL=foot
BLUETUI=bluetui-v0.8.1
NMTUI=nmtui-go_0.2.7
SUPER=
SCRIPTS_PATH_LAUNCHER=~/Projects/linops/scripts/rofi
# 󰃀
labels=(
  "     niri keybinds                 [ $SUPER     +       / ]"
  "     web search / bangs            [ $SUPER  + Shift +  W ]"
  # "󰂯  Bluetooth                 [$SUPER + Alt + b]"
  # "  Audio                     [$SUPER + Alt + a]"
  # "  Wifi                      [$SUPER + Alt + w]"
  # "     projects                      [ $SUPER  + Alt +  P ]"
  # "     tmux sessions                 [ $SUPER  + Shift +  X ]"
  "     linutil                       [ $SUPER  + Shift +  L ]"
)

choice=$(
  printf '%s\n' "${labels[@]}" |
    rofi -dmenu -matching fuzzy -i -p "Choose" \
    -theme-str "window { width: 30%; height: 25%; }"
)

echo "choice: ${choice}"

case "${choice,,}" in
*search*) $SCRIPTS_PATH_LAUNCHER/web-search.sh ;;
*niri*) $SCRIPTS_PATH_LAUNCHER/keybinds ;;
# *bluetooth*) pidof $BLUETUI || $TERMINAL --app-id=bluetui -e ~/.local/bin/$BLUETUI ;;
# *audio*) pidof wiremix || $TERMINAL --app-id=wiremix -e /usr/bin/wiremix ;;
# *wifi*) pidof $NMTUI || $TERMINAL --app-id=nmtui-go -e ~/.local/bin/$NMTUI ;;
# *projects*) $SCRIPTS_PATH_LAUNCHER/tmux-projects ;;
# *sessions*) $SCRIPTS_PATH_LAUNCHER/tmux-sessions ;;
*linutil*) $SCRIPTS_PATH_LAUNCHER/linutil ;;
esac

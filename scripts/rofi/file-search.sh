#!/usr/bin/env bash

# =========================
# Configuration
# =========================

# Directories to search
SEARCH_DIRS=(
  "$HOME/.config/niri"
  "$HOME/Documents"
  "$HOME/Projects"
)

# Terminal to launch Neovim in
TERMINAL=(foot)

# Rofi settings
ROFI_ARGS=(
  -dmenu
  -i
  -matching fuzzy
  -p "Open file"
)

# File/directory exclusions
FD_ARGS=(
  --type f
  --hidden
  --exclude .git
  --exclude node_modules
  --exclude .cache
)

# =========================
# Build file list
# =========================

files=$(
  fd "${FD_ARGS[@]}" . "${SEARCH_DIRS[@]}" 2>/dev/null |
    sort
)

# Exit if nothing was found
[[ -z "$files" ]] && exit 0

# =========================
# Rofi selection
# =========================

selected=$(
  printf '%s\n' "$files" |
    rofi "${ROFI_ARGS[@]}"
)

# Exit if user presses Escape
[[ -z "$selected" ]] && exit 0

# =========================
# Open in Neovim
# =========================

exec "${TERMINAL[@]}" -e nvim "$selected"

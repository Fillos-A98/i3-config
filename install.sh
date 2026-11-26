#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/i3"
INSTALL_PACKAGES=1

if [[ "${1:-}" == "--config-only" ]]; then
  INSTALL_PACKAGES=0
elif [[ $# -gt 0 ]]; then
  echo "Usage: $0 [--config-only]"
  exit 2
fi

run_root() {
  if [[ "$EUID" -eq 0 ]]; then
    "$@"
  elif command -v sudo >/dev/null 2>&1; then
    sudo "$@"
  else
    echo "This installer needs root privileges (sudo not found)." >&2
    exit 1
  fi
}

install_dependencies() {
  if [[ ! -r /etc/os-release ]]; then
    echo "Cannot identify this Linux distribution (/etc/os-release missing)." >&2
    exit 1
  fi

  # shellcheck disable=SC1091
  source /etc/os-release

  case "${ID:-}" in
    arch|endeavouros|manjaro)
      run_root pacman -Syu --needed --noconfirm \
        i3-wm i3status kitty rofi dex xss-lock i3lock \
        network-manager-applet libpulse feh polybar picom maim xclip dunst \
        python-pywal xorg-xrdb xorg-setxkbmap flatpak
      ;;
    fedora)
      run_root dnf install -y \
        i3 i3status kitty rofi dex xss-lock i3lock \
        network-manager-applet pulseaudio-utils feh polybar picom maim xclip dunst \
        python3-pywal xorg-x11-server-utils xorg-x11-xkb-utils flatpak
      ;;
    debian|ubuntu|linuxmint|pop)
      run_root apt-get update
      run_root apt-get install -y \
        i3 i3status kitty rofi dex xss-lock i3lock \
        network-manager-gnome pulseaudio-utils feh polybar picom maim xclip dunst \
        python3-pywal x11-xserver-utils x11-xkb-utils flatpak
      ;;
    *)
      echo "Unsupported distribution: ${ID:-unknown}" >&2
      echo "Install the dependencies listed in README.md manually, then run:" >&2
      echo "  $0 --config-only" >&2
      exit 1
      ;;
  esac

  # The i3 config calls wal from ~/.local/bin.
  if command -v wal >/dev/null 2>&1; then
    mkdir -p "$HOME/.local/bin"
    ln -sf "$(command -v wal)" "$HOME/.local/bin/wal"
  fi
}

install_config() {
  if [[ ! -f "$REPO_DIR/config" ]]; then
    echo "The i3 config file is missing from: $REPO_DIR" >&2
    exit 1
  fi

  mkdir -p "$CONFIG_DIR"
  if [[ -f "$CONFIG_DIR/config" ]]; then
    backup="$CONFIG_DIR/config.backup.$(date +%Y%m%d-%H%M%S)"
    cp -a "$CONFIG_DIR/config" "$backup"
    echo "Existing config backed up to: $backup"
  fi

  install -m 644 "$REPO_DIR/config" "$CONFIG_DIR/config"
  echo "Installed i3 config to: $CONFIG_DIR/config"
}

if [[ "$INSTALL_PACKAGES" -eq 1 ]]; then
  install_dependencies
fi

install_config

cat <<'NOTICE'

Config installed.

Some personal extras referenced by this config are not included in this repository:
  - ~/.config/rofi/everforest-rounded.rasi
  - ~/.config/rofi/powermenu.rasi
  - ~/.config/polybar/launch.sh
  - ~/.local/bin/powermenu
  - ~/.local/bin/i3-wheel-workspace
  - ~/Завантажене/paporotnik_klever_rasteniia_312780_1920x1080.jpg

Those integrations need their own files/assets. Review README.md before logging into i3.
NOTICE

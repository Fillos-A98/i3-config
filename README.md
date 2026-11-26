# i3 Config

A personal **i3wm** configuration with Kitty, Rofi, Polybar, Picom, Dunst and Pywal.

> This is a personal setup, not a universal desktop environment. A few themes, scripts and the wallpaper referenced by the config are intentionally not bundled yet.

<p align="center">
  <img src="https://img.shields.io/badge/WM-i3-5A9A8B?style=for-the-badge" alt="i3">
  <img src="https://img.shields.io/badge/platform-Linux-1793D1?style=for-the-badge&logo=linux&logoColor=white" alt="Linux">
  <img src="https://img.shields.io/badge/license-personal-lightgrey?style=for-the-badge" alt="Personal config">
</p>

## Screenshots

<p align="center">
  <strong>Desktop</strong><br>
  <img src="assets/screenshots/desktop.png" width="75%" alt="i3 desktop">
  <br><br>
</p>
<p align="center">
  <strong>Rofi launcher</strong><br>
  <img src="assets/screenshots/rofi.png" width="75%" alt="Rofi launcher">
  <br><br>
</p>
<p align="center">
  <strong>Window layout</strong><br>
  <img src="assets/screenshots/windows.png" width="75%" alt="Window layout">
</p>

<p align="">
  <sub>Desktop&nbsp;&nbsp;·&nbsp;&nbsp;Rofi launcher&nbsp;&nbsp;·&nbsp;&nbsp;Window layout</sub>
</p>

## What's included

- i3 window management and workspace keybindings
- Kitty terminal
- Rofi application launcher and window switcher
- Polybar status bar
- Picom compositor
- Dunst notifications
- Pywal-based dynamic i3 colors
- Volume and microphone mute controls
- Screenshot shortcut using maim and xclip
- US/UA keyboard layouts, switched with `Super + Space`

## Installation

Clone the repository:

```bash
git clone https://github.com/Fillos-A98/i3-config.git
cd i3-config
```

Run the installer (installs packages and copies the config):

```bash
chmod +x install.sh
./install.sh
```

To copy only the i3 config without installing packages:

```bash
./install.sh --config-only
```

The installer backs up an existing config before replacing it.

Supported package managers: **pacman** (Arch-based), **dnf** (Fedora), and **apt** (Debian/Ubuntu-based).

## Dependencies

The installer handles the main packages:

- i3 / i3status
- Kitty, Rofi, Polybar
- Picom, Dunst
- dex, xss-lock, i3lock
- NetworkManager applet
- feh, maim, xclip
- PulseAudio-compatible `pactl`
- Pywal, xrdb, setxkbmap
- Flatpak

## Keybindings

| Shortcut | Action |
|---|---|
| `Super + Enter` | Open Kitty |
| `Super + D` | Open Rofi application launcher |
| `Alt + Tab` | Switch windows with Rofi |
| `Super + 1…0` | Switch workspace |
| `Super + Shift + 1…0` | Move window to workspace |
| `Super + J/K/L/;` | Change focus |
| `Super + Shift + J/K/L/;` | Move window |
| `Super + F` | Toggle fullscreen |
| `Super + Shift + C` | Reload i3 config |
| `Super + Shift + R` | Restart i3 |
| `Super + P` | Open power menu |
| `Print` | Select and copy a screenshot |
| `Super + Alt + Mouse Wheel` | Switch workspaces |

Here, **Super** is the Windows key.

## Personal files not included

The config references a few files that are not part of this repository yet:

- `~/.config/rofi/everforest-rounded.rasi`
- `~/.config/rofi/powermenu.rasi`
- `~/.config/polybar/launch.sh`
- `~/.local/bin/powermenu`
- `~/.local/bin/i3-wheel-workspace`
- A wallpaper at `~/Завантажене/paporotnik_klever_rasteniia_312780_1920x1080.jpg`

Without these, the related launcher themes, power menu, workspace wheel helper, Polybar launch and wallpaper commands will not work as intended. Add the matching files/assets or edit those lines in `config` for your system.

## Apply changes

After installing or editing the config, reload i3 with:

```bash
i3-msg reload
```

For a full restart of i3:

```bash
i3-msg restart
```

---

Made for a personal Linux desktop. Feel free to fork and adapt it.

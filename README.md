# Terminal Recording Environment

A specialized terminal setup for creating screen recordings optimized for social media content (9:16 portrait format).

## Prerequisites

### Required packages

```bash
# Debian/Ubuntu
sudo apt install xserver-xephyr urxvt xauth

# Arch Linux
sudo pacman -S xorg-server-xephyr rxvt-unicode xorg-xauth

# Fedora
sudo dnf install xorg-x11-server-Xephyr rxvt-unicode xorg-x11-xauth
```

### Optional packages

```bash
# i3 window manager (recommended for automatic fullscreen)
sudo apt install i3  # Debian/Ubuntu
sudo pacman -S i3    # Arch Linux
sudo dnf install i3  # Fedora
```

### Required fonts

The script uses DejaVu Sans Mono font which is typically pre-installed. If missing:

```bash
sudo apt install fonts-dejavu-core  # Debian/Ubuntu
sudo pacman -S ttf-dejavu          # Arch Linux
sudo dnf install dejavu-sans-mono-fonts  # Fedora
```

## Usage

```bash
# Make script executable
chmod +x urxvt.sh

# Start recording environment
./urxvt.sh

# Exit with Ctrl+C (graceful shutdown)
```

## Features

- **720x1280 resolution** - Perfect 9:16 aspect ratio for TikTok, Instagram Reels, YouTube Shorts
- **Clean minimal prompt** - Simple green `$` prompt without distracting path information
- **Optimized appearance** - Black background with high contrast colors
- **Isolated environment** - Runs on separate X display (:2) to avoid interference
- **Graceful shutdown** - Ctrl+C cleanly terminates all spawned processes

## What it looks like

The terminal appears as a fullscreen black window with:
- Green prompt (`$`)
- White text
- Clean, borderless design
- Consistent monospace font
- 10px padding from edges

## Troubleshooting

### Terminal not fullscreen
Install i3 window manager for automatic fullscreen support

### Font rendering issues
Ensure DejaVu fonts are installed and font cache is updated:
```bash
fc-cache -fv
```

### Display already in use
The script automatically kills existing sessions on display :2, but if issues persist:
```bash
pkill Xephyr
pkill -f "DISPLAY=:2"
```

## Recording tips

1. Use OBS Studio or SimpleScreenRecorder to capture the Xephyr window
2. Set recording resolution to 720x1280 for best quality
3. The window title "Xephyr on :2" can be used to identify the window in recording software
4. Consider using a key visualizer for tutorial content
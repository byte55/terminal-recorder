# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Purpose

This repository contains scripts for setting up a specialized terminal recording environment optimized for social media content creation (9:16 portrait format).

## Key Script

### urxvt.sh
Main recording setup script that creates an isolated X11 environment with a styled terminal for screen recording.

**Features:**
- Xephyr display server on :2 (720x1280 resolution for 9:16 social media format)
- urxvt terminal with customized appearance (black background, green prompt)
- Optional i3 window manager for fullscreen terminal
- Graceful shutdown on Ctrl+C with proper cleanup

**Usage:**
```bash
./urxvt.sh  # Start recording environment
# Ctrl+C to gracefully shutdown
```

## Important Technical Details

### Display Configuration
- Uses DISPLAY=:2 for isolated X11 environment
- Resolution: 720x1280 (portrait format for social media)
- Xephyr provides the virtual display

### Terminal Styling
- Font: DejaVu Sans Mono, size 16
- Letter spacing: -1 (reduced for better readability)
- Prompt: Simple green "$" without path
- No scrollbar, borderless design
- 10px internal border padding

### Process Management
- Stores PIDs for Xephyr, i3 (if available), and urxvt
- Trap handler for SIGINT/SIGTERM provides clean shutdown
- Kills processes in reverse startup order

### Common Issues & Solutions

1. **Boolean option errors**: urxvt uses +/- syntax, not true/false
   - Use `+sb` to disable scrollbar
   - Use `-bl` to enable borderless

2. **Terminal not fullscreen**: i3 window manager handles this automatically if installed

3. **PATH issues**: Script preserves environment PATH to ensure commands like `claude` are available

4. **Prompt shows full path**: Use `bash --norc` to avoid loading .bashrc configurations

## Development Notes

When modifying the terminal setup:
- Test cleanup functionality to ensure no orphaned processes
- Verify terminal fills entire Xephyr window
- Check that custom commands remain accessible in the terminal session
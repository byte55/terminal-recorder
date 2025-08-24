#!/bin/bash
# Recording Setup - urxvt für Social Media (9:16 Format)

echo "=== Recording Environment Setup ==="

# Cleanup-Funktion für graceful shutdown
cleanup() {
    echo -e "\n🛑 Shutting down recording environment..."
    
    # Kill processes in reverse order
    [ ! -z "$URXVT_PID" ] && kill $URXVT_PID 2>/dev/null
    [ ! -z "$I3_PID" ] && kill $I3_PID 2>/dev/null
    [ ! -z "$XEPHYR_PID" ] && kill $XEPHYR_PID 2>/dev/null
    
    # Additional cleanup
    pkill -f "DISPLAY=:2" 2>/dev/null
    pkill -f "Xephyr.*:2" 2>/dev/null
    pkill -f "i3.*-S /tmp/i3-socket-:2" 2>/dev/null
    
    echo "✅ Recording environment closed"
    exit 0
}

# Trap für Ctrl+C (SIGINT)
trap cleanup SIGINT SIGTERM

# Initial Cleanup
pkill -f "DISPLAY=:2"
pkill -f "Xephyr.*:2"
pkill -f "i3.*-S /tmp/i3-socket-:2"
sleep 2

# Xephyr starten - 9:16 Format (optimiert für Social Media)
# 1080x1920 (Full HD Portrait) oder 720x1280 (HD Portrait)
Xephyr -screen 720x1280 :2 -ac -noreset &
XEPHYR_PID=$!
sleep 3

# X-Authority
xauth add :2 . $(mcookie)

# i3 Window Manager starten (falls vorhanden)
if command -v i3 &> /dev/null; then
    DISPLAY=:2 i3 -c /dev/null &
    I3_PID=$!
    sleep 2
fi

# urxvt mit korrekten Farben - i3 macht es automatisch fullscreen
DISPLAY=:2 XAUTHORITY=$HOME/.Xauthority urxvt \
    -fn "xft:DejaVu Sans Mono:size=16:antialias=true" \
    -letsp -1 \
    -bg "#000000" \
    -fg "#ffffff" \
    -cr "#00ff00" \
    -color0 "#000000" \
    -color1 "#ff5555" \
    -color2 "#50fa7b" \
    -color3 "#f1fa8c" \
    -color4 "#bd93f9" \
    -color5 "#ff79c6" \
    -color6 "#8be9fd" \
    -color7 "#bbbbbb" \
    -color8 "#555555" \
    -color9 "#ff5555" \
    -color10 "#50fa7b" \
    -color11 "#f1fa8c" \
    -color12 "#bd93f9" \
    -color13 "#ff79c6" \
    -color14 "#8be9fd" \
    -color15 "#ffffff" \
    +sb \
    -bl \
    -internalBorder 10 \
    -e bash --norc -c 'export PS1="\[\e[1;32m\]$ \[\e[0m\]"; export TERM=xterm-256color; export PATH=$PATH; clear; exec bash --norc' &
URXVT_PID=$!

echo ""
echo "🎬 urxvt Terminal (720x1280) gestartet!"
echo "✅ Kurzer Prompt: grünes $"
echo "📹 Ready für Social Media Recording!"
echo ""
echo "📌 Drücke Ctrl+C zum Beenden"

# Warte auf urxvt oder interrupt
wait $URXVT_PID

# Wenn urxvt normal beendet wird, cleanup ausführen
cleanup

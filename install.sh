#!/usr/bin/env bash
# Install the Super+H hotkey that clicks the Claude desktop mic button (GNOME on X11).
set -euo pipefail
cd "$(dirname "$0")"

sudo apt-get install -y python3-opencv python3-gi gir1.2-gtk-3.0 xdotool libnotify-bin

install -Dm755 claude-mic-hold ~/.local/bin/claude-mic-hold
install -Dm644 mic.png ~/.local/share/claude-mic/mic.png

KEY=org.gnome.settings-daemon.plugins.media-keys
P=/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/claude-mic/
LIST=$(gsettings get $KEY custom-keybindings)
if [[ $LIST != *"$P"* ]]; then
  if [[ $LIST == "@as []" || $LIST == "[]" ]]; then LIST="['$P']"; else LIST="${LIST%]}, '$P']"; fi
  gsettings set $KEY custom-keybindings "$LIST"
fi
gsettings set $KEY.custom-keybinding:$P name 'Claude mic'
gsettings set $KEY.custom-keybinding:$P command "/usr/bin/python3 $HOME/.local/bin/claude-mic-hold"
gsettings set $KEY.custom-keybinding:$P binding '<Super>h'
echo "Done. Press Super+H with the Claude desktop app visible."

#!/usr/bin/env bash
set -euo pipefail
THEME="commodore69"
DIR="/usr/share/plymouth/themes/${THEME}"
FONT_SRC="C64_Pro_Mono-STYLE.ttf"

[[ $EUID -eq 0 ]] || { echo "ERROR: run as root"; exit 1; }
[[ -f "$FONT_SRC" ]] || { echo "ERROR: $FONT_SRC not found"; exit 1; }

install -Dm644 "$FONT_SRC" "/usr/share/fonts/TTF/$FONT_SRC"
fc-cache -f
echo "[✓] Font installed"

install -d "$DIR"
install -m644 commodore69.script   "$DIR/"
install -m644 commodore69.plymouth "$DIR/"
install -m644 "$FONT_SRC"          "$DIR/"
install -m644 *.png                "$DIR/"
echo "[✓] Theme files installed → $DIR"

CONF="/etc/mkinitcpio.conf"
if ! grep -qE '\bplymouth\b' "$CONF"; then
    sed -i 's/\budev\b/udev plymouth/' "$CONF"
    echo "[✓] Added 'plymouth' hook"
else
    echo "[i] 'plymouth' hook already present"
fi

plymouth-set-default-theme "$THEME"
echo "[✓] Default theme set"

echo ""
echo "Kernel parameters needed:  quiet splash rd.luks=1"
echo "Rebuilding initramfs..."
mkinitcpio -P
echo ""
echo "Done. Reboot to see the splash."
echo ""
echo "Preview:  sudo plymouthd --debug --tty=/dev/tty7 & sudo plymouth --show-splash; sleep 8; sudo plymouth quit"
echo "LUKS sim: sudo plymouth ask-for-password --prompt='Enter passphrase for sda3:'"

#!/data/data/com.termux/files/usr/bin/bash
# Backup current settings
# Developer: MD. ZIAUL ISLAM

set -e
source "$ZIAUX_DIR/core/utils.sh"

clear
ziaux_logo
echo -e "${GRN}Backup Settings${NC}"
echo

ensure_backup_dir
ts="$(date +%Y%m%d_%H%M%S)"
dest="$HOME/.ziaux_backup/$ts"
mkdir -p "$dest"

[ -f "$HOME/.bashrc" ] && cp -f "$HOME/.bashrc" "$dest/bashrc.bak" || true
[ -f "$PREFIX/etc/motd" ] && cp -f "$PREFIX/etc/motd" "$dest/motd.bak" || true
[ -d "$HOME/.termux" ] && cp -rf "$HOME/.termux" "$dest/termux" || true

echo -e "${GRN}[+] Backup saved to: $dest${NC}"
ziaux_pause

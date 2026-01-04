#!/data/data/com.termux/files/usr/bin/bash
# Restore from backup
# Developer: MD. ZIAUL ISLAM

set -e
source "$ZIAUX_DIR/core/utils.sh"

clear
ziaux_logo
echo -e "${GRN}Restore Settings${NC}"
echo

if [ ! -d "$HOME/.ziaux_backup" ]; then
  echo "No backup directory found."
  ziaux_pause
  exit 0
fi

echo "Available backups:"
ls -1 "$HOME/.ziaux_backup" | tail -n 20 || true
echo
read -r -p "Enter backup folder name (e.g. 20260104_120000): " name
src="$HOME/.ziaux_backup/$name"

if [ ! -d "$src" ]; then
  echo "Backup not found: $src"
  ziaux_pause
  exit 0
fi

[ -f "$src/bashrc.bak" ] && cp -f "$src/bashrc.bak" "$HOME/.bashrc" || true
[ -f "$src/motd.bak" ] && cp -f "$src/motd.bak" "$PREFIX/etc/motd" || true
[ -d "$src/termux" ] && (rm -rf "$HOME/.termux"; cp -rf "$src/termux" "$HOME/.termux") || true

echo -e "${GRN}[+] Restored. Restart Termux or run: source ~/.bashrc${NC}"
ziaux_pause

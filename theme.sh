#!/data/data/com.termux/files/usr/bin/bash
# Theme manager (adds aliases + prompt preset)
# Developer: MD. ZIAUL ISLAM

set -e
source "$ZIAUX_DIR/core/utils.sh"

clear
ziaux_logo
echo -e "${GRN}Theme Apply${NC}"
echo

echo "1) Hacker"
echo "2) Neon"
echo "3) Minimal"
echo
read -r -p "Choose theme: " t

backup_file "$HOME/.bashrc"

marker="# >>> ZIAUX_THEME >>>"
remove_block "$HOME/.bashrc" "$marker"

case "$t" in
  1) theme_file="$ZIAUX_DIR/themes/hacker.theme" ;;
  2) theme_file="$ZIAUX_DIR/themes/neon.theme" ;;
  3) theme_file="$ZIAUX_DIR/themes/minimal.theme" ;;
  *) echo "Invalid"; ziaux_pause; exit 0 ;;
esac

content="$(cat "$theme_file")"
append_once "$HOME/.bashrc" "$marker" "$content"

echo -e "\n${GRN}[+] Theme applied. Run: source ~/.bashrc${NC}"
ziaux_pause

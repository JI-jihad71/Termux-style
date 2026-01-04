#!/data/data/com.termux/files/usr/bin/bash
# Reset ZIAUX changes from .bashrc
# Developer: MD. ZIAUL ISLAM

set -e
source "$ZIAUX_DIR/core/utils.sh"

clear
ziaux_logo
echo -e "${GRN}Reset ZIAUX Changes${NC}"
echo

read -r -p "This will remove ZIAUX blocks from ~/.bashrc. Continue? (y/n): " yn
case "$yn" in
  y|Y)
    backup_file "$HOME/.bashrc"
    remove_block "$HOME/.bashrc" "# >>> ZIAUX_PROMPT >>>"
    remove_block "$HOME/.bashrc" "# >>> ZIAUX_THEME >>>"
    echo -e "${GRN}[+] Removed ZIAUX blocks. Run: source ~/.bashrc${NC}"
    ;;
  *) echo "Cancelled." ;;
esac

ziaux_pause

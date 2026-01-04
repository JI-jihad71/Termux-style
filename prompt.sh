#!/data/data/com.termux/files/usr/bin/bash
# Prompt (PS1) customization
# Developer: MD. ZIAUL ISLAM

set -e
source "$ZIAUX_DIR/core/utils.sh"

clear
ziaux_logo
echo -e "${GRN}Prompt (PS1) Customization${NC}"
echo

echo "1) Hacker (green)"
echo "2) Minimal"
echo "3) Neon"
echo "4) Custom text"
echo
read -r -p "Choose: " p

backup_file "$HOME/.bashrc"

marker="# >>> ZIAUX_PROMPT >>>"

remove_block "$HOME/.bashrc" "$marker"

case "$p" in
  1) ps1="PS1='\[\e[1;32m\]┌─[ZIAUX@\h]\[\e[1;31m\]>\[\e[1;32m\]\w\n└─$\[\e[0m\] '" ;;
  2) ps1="PS1='\[\e[1;36m\]\w\[\e[0m\] $ '" ;;
  3) ps1="PS1='\[\e[1;35m\]ZIAUX\[\e[1;36m\]:\w\[\e[0m\] $ '" ;;
  4)
    read -r -p "Enter your custom PS1 (raw, e.g. \u@\h:\w$ ): " custom
    ps1="PS1='$custom'"
    ;;
  *) echo "Invalid"; ziaux_pause; exit 0 ;;
esac

append_once "$HOME/.bashrc" "$marker" "$ps1"

echo -e "\n${GRN}[+] Prompt updated. Restart Termux or run: source ~/.bashrc${NC}"
ziaux_pause

#!/data/data/com.termux/files/usr/bin/bash
# Package installer
# Developer: MD. ZIAUL ISLAM

set -e
source "$ZIAUX_DIR/core/utils.sh"

clear
ziaux_logo
echo -e "${GRN}Install Useful Packages${NC}"
echo

echo "This will install: git, nano, curl, wget, neofetch, python, openssh, zip, unzip"
read -r -p "Continue? (y/n): " yn
case "$yn" in
  y|Y)
    pkg update -y
    pkg install -y git nano curl wget neofetch python openssh zip unzip
    echo -e "\n${GRN}[+] Packages installed.${NC}"
    ;;
  *) echo "Skipped." ;;
esac

ziaux_pause

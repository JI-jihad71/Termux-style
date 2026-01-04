#!/data/data/com.termux/files/usr/bin/bash
# ZIAUX - Termux Customization Toolkit
# Developer: MD. ZIAUL ISLAM

set -e

ZIAUX_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export ZIAUX_DIR

# Load helpers
source "$ZIAUX_DIR/core/utils.sh"

while true; do
  clear
  ziaux_logo
  echo -e "${CYN}ZIAUX - Termux Customization Toolkit${NC}"
  echo -e "${YEL}Developer: MD. ZIAUL ISLAM${NC}"
  echo
  echo "1) Change Banner"
  echo "2) Customize Prompt"
  echo "3) Apply Theme"
  echo "4) Install Packages"
  echo "5) System Info"
  echo "6) Font Style (Termux:Styling)"
  echo "7) Backup Settings"
  echo "8) Restore Settings"
  echo "9) Reset (remove ZIAUX changes)"
  echo "0) Exit"
  echo
  read -r -p "Select option: " opt

  case "$opt" in
    1) bash "$ZIAUX_DIR/core/banner.sh" ;;
    2) bash "$ZIAUX_DIR/core/prompt.sh" ;;
    3) bash "$ZIAUX_DIR/core/theme.sh" ;;
    4) bash "$ZIAUX_DIR/core/package.sh" ;;
    5) bash "$ZIAUX_DIR/core/info.sh" ;;
    6) bash "$ZIAUX_DIR/core/font.sh" ;;
    7) bash "$ZIAUX_DIR/core/backup.sh" ;;
    8) bash "$ZIAUX_DIR/core/restore.sh" ;;
    9) bash "$ZIAUX_DIR/core/reset.sh" ;;
    0) exit 0 ;;
    *) echo "Invalid option"; sleep 1 ;;
  esac
done

#!/data/data/com.termux/files/usr/bin/bash
# Font styling helper (Termux:Styling)
# Developer: MD. ZIAUL ISLAM

set -e
source "$ZIAUX_DIR/core/utils.sh"

clear
ziaux_logo
echo -e "${GRN}Font & Color Styling${NC}"
echo
echo "For fonts/colors you need the 'Termux:Styling' app."
echo "If installed, you can open styling UI by running: termux-style"
echo
if command -v termux-style >/dev/null 2>&1; then
  read -r -p "Open Termux:Styling now? (y/n): " yn
  case "$yn" in
    y|Y) termux-style ;;
    *) ;;
  esac
else
  echo -e "${YEL}[i] termux-style command not found.${NC}"
  echo "Install Termux:Styling from F-Droid / Play Store (if available)."
fi
ziaux_pause

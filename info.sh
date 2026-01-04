#!/data/data/com.termux/files/usr/bin/bash
# System info
# Developer: MD. ZIAUL ISLAM

set -e
source "$ZIAUX_DIR/core/utils.sh"

clear
ziaux_logo
echo -e "${GRN}System Info${NC}"
echo
echo -e "${CYN}User:${NC} $USER"
echo -e "${CYN}Shell:${NC} $SHELL"
echo -e "${CYN}Prefix:${NC} $PREFIX"
echo -e "${CYN}Home:${NC} $HOME"
echo -e "${CYN}Uptime:${NC} $(uptime -p 2>/dev/null || echo N/A)"
echo
command -v neofetch >/dev/null 2>&1 && neofetch || true
echo
echo -e "${YEL}Developer: MD. ZIAUL ISLAM${NC}"
ziaux_pause

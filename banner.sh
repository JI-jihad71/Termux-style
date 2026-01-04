#!/data/data/com.termux/files/usr/bin/bash
# Banner manager
# Developer: MD. ZIAUL ISLAM

set -e
source "$ZIAUX_DIR/core/utils.sh"

clear
ziaux_logo
echo -e "${GRN}Banner / MOTD Setup${NC}"
echo "This sets Termux welcome message in: $PREFIX/etc/motd"
echo

read -r -p "Enter your banner title (default: ZIAUX): " title
title="${title:-ZIAUX}"

read -r -p "Enter subtitle (default: Developer: MD. ZIAUL ISLAM): " sub
sub="${sub:-Developer: MD. ZIAUL ISLAM}"

backup_file "$PREFIX/etc/motd"

cat > "$PREFIX/etc/motd" <<EOF
$title - Termux Customized
$sub
EOF

echo -e "\n${GRN}[+] Banner applied to $PREFIX/etc/motd${NC}"
ziaux_pause

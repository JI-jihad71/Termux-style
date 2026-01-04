#!/data/data/com.termux/files/usr/bin/bash
# Shared helpers for ZIAUX
# Developer: MD. ZIAUL ISLAM

set -e

RED="\e[1;31m"
GRN="\e[1;32m"
YEL="\e[1;33m"
BLU="\e[1;34m"
MAG="\e[1;35m"
CYN="\e[1;36m"
WHT="\e[1;37m"
NC="\e[0m"

ziaux_logo() {
  cat "$ZIAUX_DIR/assets/logo.txt"
  echo
}

ziaux_pause() {
  echo
  read -r -p "Press Enter to continue..." _
}

ensure_backup_dir() {
  mkdir -p "$HOME/.ziaux_backup"
}

backup_file() {
  # backup_file <filepath>
  local f="$1"
  ensure_backup_dir
  if [ -f "$f" ]; then
    cp -f "$f" "$HOME/.ziaux_backup/$(basename "$f").bak" 2>/dev/null || true
  fi
}

append_once() {
  # append_once <file> <marker> <content>
  local file="$1"
  local marker="$2"
  local content="$3"
  touch "$file"
  if ! grep -q "$marker" "$file" 2>/dev/null; then
    echo "" >> "$file"
    echo "$marker" >> "$file"
    echo "$content" >> "$file"
    echo "$marker" >> "$file"
  fi
}

remove_block() {
  # remove_block <file> <marker>
  local file="$1"
  local marker="$2"
  [ -f "$file" ] || return 0
  # delete from first marker to next marker (inclusive)
  sed -i "/$marker/{:a;N;/$marker/!ba;d;}" "$file" 2>/dev/null || true
}

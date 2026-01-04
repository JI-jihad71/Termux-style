#!/data/data/com.termux/files/usr/bin/bash
# Quick installer for ZIAUX
# Developer: MD. ZIAUL ISLAM

set -e
cd "$(dirname "$0")"

chmod +x ziaux.sh core/*.sh || true

echo "[+] Installing required packages..."
pkg update -y
pkg install -y git nano curl wget neofetch proot

echo "[+] Applying safe defaults (no prompt overwrite unless you choose inside tool)..."
echo "[i] Run: ./ziaux.sh"
echo
echo "ZIAUX installed ✅  | Developer: MD. ZIAUL ISLAM"

# ZIAUX – Termux Customization Toolkit
**Developer: MD. ZIAUL ISLAM**

A simple, GitHub-ready Termux customization toolkit for:
- Banner (motd)
- Prompt (PS1)
- Themes
- Package installer
- System info
- Font styling (via Termux:Styling)
- Backup / Restore
- Reset to default

## Requirements
- Termux (latest)
- Optional: Termux:Styling app (for fonts/colors)

## Install
```bash
pkg update && pkg upgrade -y
pkg install git -y
git clone <YOUR_GITHUB_REPO_URL>
cd ZIAUX
chmod +x install.sh ziaux.sh
./install.sh
./ziaux.sh
```

## Notes
- ZIAUX writes changes to: `~/.bashrc` and optional `~/.termux/*`
- Before writing, it creates backups: `~/.ziaux_backup/`

## License
MIT

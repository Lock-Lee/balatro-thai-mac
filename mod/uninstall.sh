#!/bin/bash
# ถอนมอดภาษาไทย (ไม่แตะเซฟ)
set -euo pipefail
DATA="$HOME/Library/Application Support/Balatro"
rm -rf "$DATA/Mods/ThaiMac" "$HOME/Applications/Balatro Thai.app" "/Applications/Balatro Thai.app"
rm -f "$DATA/localization/th_TH.lua" "$DATA/resources/fonts/ThaiUI.ttf" "$HOME/Desktop/Balatro Thai.command" "$HOME/Library/Application Support/Balatro Thai/version"
[ -L "$HOME/Desktop/Balatro Thai" ] && rm -f "$HOME/Desktop/Balatro Thai"
echo "ถอนมอดภาษาไทยแล้ว เปิดเกมผ่าน Steam ได้ตามปกติ"
echo "เซฟที่สำรองไว้ยังอยู่ที่ ~/Library/Application Support/Balatro Thai/save-backup"

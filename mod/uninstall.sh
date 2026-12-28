#!/bin/bash
# ถอนมอดภาษาไทย (ไม่แตะเซฟ)
set -euo pipefail
DATA="$HOME/Library/Application Support/Balatro"
rm -rf "$DATA/Mods/ThaiMac"
rm -f "$DATA/localization/th_TH.lua" "$DATA/resources/fonts/ThaiUI.ttf" "$HOME/Desktop/Balatro Thai.command" "$HOME/Desktop/Balatro Thai"
rm -rf "$HOME/Applications/Balatro Thai.app"
echo "ถอนมอดภาษาไทยแล้ว เปิดเกมผ่าน Steam ได้ตามปกติ"
echo "Lovely (liblovely.dylib) ยังอยู่ในโฟลเดอร์เกม เผื่อมีมอดอื่นใช้ และจะไม่ทำงานเมื่อเปิดผ่าน Steam"

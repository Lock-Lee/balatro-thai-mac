#!/bin/bash
# วางแอป Balatro Thai ลงเครื่อง แล้วติดตั้งมอดให้เลย
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
[ "$(uname)" = "Darwin" ] || { echo "ใช้กับ Mac เท่านั้น"; exit 1; }
APP="$HOME/Applications/Balatro Thai.app"
mkdir -p "$HOME/Applications"
rm -rf "$APP"; cp -R "$HERE/Balatro Thai.app" "$APP"
xattr -dr com.apple.quarantine "$APP" 2>/dev/null || true
"$APP/Contents/MacOS/launch" --install-only
rm -f "$HOME/Desktop/Balatro Thai.command"
ln -sfn "$APP" "$HOME/Desktop/Balatro Thai"
echo
echo "พร้อมเล่น: เปิด Balatro Thai จากเดสก์ท็อป, Launchpad หรือ Spotlight"

#!/bin/bash
# สร้างแอป Balatro Thai ไว้ในโฟลเดอร์ที่ระบุ: make-app.sh <โฟลเดอร์> [ที่อยู่เกม]
set -euo pipefail
APP="$1/Balatro Thai.app"; GAME="${2:-}"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cat > "$APP/Contents/Info.plist" <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Balatro Thai</string>
<key>CFBundleDisplayName</key><string>Balatro Thai</string>
<key>CFBundleIdentifier</key><string>io.github.lock-lee.balatro-thai</string>
<key>CFBundleVersion</key><string>1.0.1</string>
<key>CFBundleShortVersionString</key><string>1.0.1</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleExecutable</key><string>launch</string>
<key>CFBundleIconFile</key><string>AppIcon</string>
<key>LSMinimumSystemVersion</key><string>11.0</string>
</dict></plist>
P
{
  echo '#!/bin/bash'
  printf 'GAME=%q\n' "$GAME"
  cat <<'S'
[ -n "$GAME" ] || GAME="$HOME/Library/Application Support/Steam/steamapps/common/Balatro"
RES="$(cd "$(dirname "$0")/../Resources" && pwd)"

say() { /usr/bin/osascript -e "display dialog \"$1\" with title \"Balatro Thai\" buttons {\"ตกลง\"} default button 1" >/dev/null 2>&1; }

if [ ! -d "$GAME/Balatro.app" ]; then say "ไม่พบเกม Balatro เปิด Steam แล้วติดตั้งเกมก่อน"; exit 1; fi
if [ ! -f "$GAME/liblovely.dylib" ]; then say "ยังไม่ได้ติดตั้งมอดภาษาไทย รัน install.sh ก่อน"; exit 1; fi

# use the icon of the player's own copy of the game
if [ ! -f "$RES/AppIcon.icns" ]; then
  for i in "$GAME/Balatro.app/Contents/Resources/"*.icns; do
    [ -f "$i" ] && cp "$i" "$RES/AppIcon.icns" 2>/dev/null && touch "$RES/../.." 2>/dev/null; break
  done
fi

# the game needs Steam running
if ! /usr/bin/pgrep -x steam_osx >/dev/null; then
  /usr/bin/open -g -a Steam
  for _ in $(seq 30); do /usr/bin/pgrep -x steam_osx >/dev/null && break; sleep 1; done
  sleep 8
fi

cd "$GAME" || exit 1
export DYLD_INSERT_LIBRARIES="$GAME/liblovely.dylib"
exec ./Balatro.app/Contents/MacOS/love
S
} > "$APP/Contents/MacOS/launch"
chmod +x "$APP/Contents/MacOS/launch"
if [ -n "$GAME" ]; then
  for i in "$GAME/Balatro.app/Contents/Resources/"*.icns; do [ -f "$i" ] && cp "$i" "$APP/Contents/Resources/AppIcon.icns"; break; done
fi

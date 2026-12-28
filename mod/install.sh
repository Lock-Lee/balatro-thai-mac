#!/bin/bash
# ติดตั้งมอดภาษาไทยสำหรับ Balatro บน Mac (เวอร์ชัน Steam)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
GAME="${BALATRO_DIR:-$HOME/Library/Application Support/Steam/steamapps/common/Balatro}"
DATA="$HOME/Library/Application Support/Balatro"
VER="v0.10.0"

die() { echo; echo "หยุดติดตั้ง: $1"; exit 1; }

[ "$(uname)" = "Darwin" ] || die "สคริปต์นี้ใช้กับ Mac เท่านั้น"
[ -d "$GAME/Balatro.app" ] || die "ไม่พบเกมที่ $GAME
ถ้าลงเกมไว้ที่อื่น ให้รัน: BALATRO_DIR=\"/ที่อยู่/ของ/Balatro\" bash install.sh"
if pgrep -f "Balatro.app/Contents/MacOS" >/dev/null; then die "ปิดเกม Balatro ก่อน แล้วรันใหม่"; fi

case "$(uname -m)" in
  arm64)  ARCH=aarch64; SUM=77aeab72adb4e89a5ff6f4df17c4035236d047f46f7513092b042b1558302436 ;;
  x86_64) ARCH=x86_64;  SUM=0c9e08cac8837b500290a4106221da364ce3610bc0d4a927ba02d6c48e84cf5a ;;
  *) die "ไม่รู้จักชิปเครื่องนี้" ;;
esac

if [ -d "$DATA" ]; then
  BK="$HOME/Documents/Balatro-save-backup-$(date +%Y%m%d-%H%M%S)"
  echo "1/4 สำรองเซฟไว้ที่ $BK"
  cp -R "$DATA" "$BK"
else
  echo "1/4 ยังไม่มีเซฟ ข้ามการสำรอง"
fi

if [ -f "$GAME/liblovely.dylib" ]; then
  echo "2/4 มี Lovely อยู่แล้ว ใช้ตัวเดิม"
else
  echo "2/4 ดาวน์โหลด Lovely $VER จาก GitHub (ประมาณ 2 MB)"
  TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
  curl -fL --progress-bar -o "$TMP/lovely.tgz" \
    "https://github.com/ethangreen-dev/lovely-injector/releases/download/$VER/lovely-$ARCH-apple-darwin.tar.gz"
  [ "$(shasum -a 256 "$TMP/lovely.tgz" | cut -d' ' -f1)" = "$SUM" ] || die "ไฟล์ที่โหลดมาไม่ตรงกับต้นฉบับ"
  tar xzf "$TMP/lovely.tgz" -C "$TMP"
  cp "$TMP/liblovely.dylib" "$GAME/"
fi

echo "3/4 วางไฟล์ภาษาไทย"
mkdir -p "$DATA/Mods/ThaiMac" "$DATA/localization" "$DATA/resources/fonts"
cp "$HERE/files/ThaiMac/"* "$DATA/Mods/ThaiMac/"
cp "$HERE/files/localization/th_TH.lua" "$DATA/localization/"
rm -f "$DATA/resources/fonts/ThemPixels9x16mix.ttf"
cp "$HERE/files/resources/fonts/ThaiUI.ttf" "$DATA/resources/fonts/"

echo "4/4 สร้างตัวเปิดเกมบนเดสก์ท็อป"
LAUNCH="$HOME/Desktop/Balatro Thai.command"
{
  echo '#!/bin/bash'
  printf 'cd %q || exit 1\n' "$GAME"
  echo 'DYLD_INSERT_LIBRARIES=liblovely.dylib ./Balatro.app/Contents/MacOS/love'
} > "$LAUNCH"
chmod +x "$LAUNCH"

echo
echo "เสร็จแล้ว เปิด Steam ค้างไว้ แล้วดับเบิลคลิก Balatro Thai บนเดสก์ท็อป"
echo "ในเกมกดปุ่มภาษามุมขวาล่าง แล้วเลือก ไทย"

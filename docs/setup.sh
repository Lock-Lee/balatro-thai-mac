#!/bin/bash
# ติดตั้งบรรทัดเดียว: curl -fsSL https://lock-lee.github.io/balatro-thai-mac/setup.sh | bash
main() {
  set -euo pipefail
  [ "$(uname)" = "Darwin" ] || { echo "ใช้กับ Mac เท่านั้น"; exit 1; }
  T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
  echo "กำลังดาวน์โหลด Balatro Thai..."
  curl -fL --progress-bar -o "$T/b.zip" https://lock-lee.github.io/balatro-thai-mac/Balatro-Thai-Mac.zip
  /usr/bin/ditto -xk "$T/b.zip" "$T"
  bash "$T/Balatro-Thai-Mac/install.sh"
}
main

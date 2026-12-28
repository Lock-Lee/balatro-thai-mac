#!/bin/bash
# Builds docs/Balatro-Thai.dmg and docs/Balatro-Thai-Mac.zip (needs zip and genisoimage)
set -euo pipefail
cd "$(dirname "$0")/.."
python3 tools/build.py
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
A="$T/dmg/Balatro Thai.app/Contents"; mkdir -p "$A/MacOS" "$A/Resources"
cp app/Info.plist "$A/"; cp app/launch "$A/MacOS/"; chmod 755 "$A/MacOS/launch"
cp -R app/files app/LICENSE-* "$A/Resources/"
ln -s /Applications "$T/dmg/Applications"; cp mod/README.txt "$T/dmg/README.txt"
rm -f docs/Balatro-Thai.dmg docs/Balatro-Thai-Mac.zip
genisoimage -quiet -V "Balatro Thai" -D -R -no-pad -input-charset utf-8 -o docs/Balatro-Thai.dmg "$T/dmg"
mkdir "$T/Balatro-Thai-Mac"; cp -R "$T/dmg/Balatro Thai.app" mod/README.txt mod/install.sh mod/uninstall.sh "$T/Balatro-Thai-Mac/"
(cd "$T" && zip -qrX z.zip Balatro-Thai-Mac); mv "$T/z.zip" docs/Balatro-Thai-Mac.zip
ls -l docs

#!/usr/bin/env bash
# Exact public catalog APK is transient input only; never commit it or the decode.
set -euo pipefail
src="$(cd -- "$(dirname -- "$0")" && pwd)"
test "$#" = 2
work="$1"
bt="$2"
mkdir -p "$work"
work="$(cd -- "$work" && pwd)"
test ! -e "$work/decoded"
test ! -e "$work/mod"
cd "$work"
curl -fsSL --retry 2 --max-time 60 https://apps4flip.nyc3.cdn.digitaloceanspaces.com/jstream.apk -o jstream.apk
test "$(stat -c %s jstream.apk)" = 1189265
printf '%s  %s\n' 296944b278da2a342f8fe7f3ad05160861b4f794403a4db961abde4dafafa1c3 jstream.apk | sha256sum -c
curl -fsSL --retry 2 --max-time 120 https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar -o apktool.jar
printf '%s  %s\n' dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423 apktool.jar | sha256sum -c
"$bt/apksigner" verify --print-certs jstream.apk | grep -F 1e08a903aef9c3a721510b64ec764d01d3d094eb954161b62544ea8f187b5953
java -jar apktool.jar d -f -o decoded -p ./framework jstream.apk
cp -a decoded mod
python3 "$src/modify.py"
python3 "$src/finish.py"
python3 "$src/modern.py"
python3 "$src/verify-modern.py" "$work"
python3 "$src/softkeys.py"
python3 "$src/verify-softkeys.py" "$work"
python3 "$src/transport.py"
python3 "$src/catalog.py"
python3 "$src/playback.py"
python3 "$src/station-prefer.py"
python3 "$src/metadata.py"
python3 "$src/lookup.py"
python3 "$src/verify-lookup.py" "$work/mod"
python3 "$src/verify-playback.py" "$work"
python3 "$src/verify-station-prefer.py" "$work"
python3 "$src/version.py"
python3 "$src/source-mirror.py" verify "$work/mod" "$src/source"
java -jar apktool.jar b -p ./framework mod -o candidate-unsigned.apk
python3 "$src/verify.py" "$work" "$bt"

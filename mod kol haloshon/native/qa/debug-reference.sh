#!/usr/bin/env bash
# Side-by-side reference for the 0.1.0 production conversion. The old central
# debug listing is intentionally deleted after release; regenerate from exact
# immutable source when the old signed release is unavailable.
set -euo pipefail
[[ $# = 7 ]] || { echo 'usage: debug-reference.sh work base.apk platform.jar build-tools apktool.jar ephemeral.jks source-repository'; exit 2; }
work="$(realpath -m "$1")"; base="$(realpath "$2")"; platform="$(realpath "$3")"; bt="$(realpath "$4")"; apktool="$(realpath "$5")"; key="$(realpath "$6")"; repo="$7"
pin=33fe102c78652756e68d6273ed48964685f123f9
mkdir -p "$work"
out="$work/debug-reference.apk"
test ! -e "$out"
if [[ "${KOL_DEBUG_FORCE_REBUILD:-0}" != 1 ]] && curl -fL --retry 2 --max-time 60 https://github.com/Shomer-TCL/releases/releases/download/com.shomer.kolh.debug-2.59/shomer-kol-haloshon.debug-2.59.apk -o "$out"; then
  printf '%s  %s\n' e71578497be9d6233d49dc55b4ac2bfcdeb411469472c9e32ce3173544ba82ed "$out" | sha256sum -c -
  "$bt/apksigner" verify --print-certs "$out" | grep -F '10e9ff9c5eab7e2a12b56eb0a92a012848c3e1953c7ae1a9941cdde2809e3eda'
else
  rm -f "$out"
  src="$work/debug-fixture-src"; git init -q "$src"
  git -C "$src" fetch --depth 1 "$repo" "$pin"
  git -C "$src" checkout -q --detach FETCH_HEAD
  test "$(git -C "$src" rev-parse HEAD)" = "$pin"
  bash "$src/mod kol haloshon/native/build-native.sh" "$base" "$platform" "$bt" "$work/debug-fixture-build" "$apktool"
  "$bt/zipalign" -f 4 "$work/debug-fixture-build/native-unsigned.apk" "$work/debug-fixture-aligned.apk"
  "$bt/apksigner" sign --ks "$key" --ks-pass pass:disposable123 --ks-key-alias offline --out "$out" "$work/debug-fixture-aligned.apk"
  echo "PASS: locally regenerated exact debug source $pin with a disposable test key; no release signing."
fi
"$bt/apksigner" verify "$out"
"$bt/aapt" dump badging "$out" | grep -F "package: name='com.shomer.kolh.debug' versionCode='259' versionName='2.59'"

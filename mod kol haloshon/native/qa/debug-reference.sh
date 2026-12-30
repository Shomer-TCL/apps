#!/usr/bin/env bash
set -euo pipefail
[[ $# = 7 ]] || exit 2
work="$(realpath -m "$1")"; base="$(realpath "$2")"; platform="$(realpath "$3")"; bt="$(realpath "$4")"; apktool="$(realpath "$5")"; key="$(realpath "$6")"; repo="$7"
pin=9055fd64f27f484504864e8da256feac31105e33
src="$work/debug-fixture-src"; git init -q "$src"
git -C "$src" fetch --depth 1 "$repo" "$pin"
git -C "$src" checkout -q --detach FETCH_HEAD
test "$(git -C "$src" rev-parse HEAD)" = "$pin"
bash "$src/mod kol haloshon/native/build-native.sh" "$base" "$platform" "$bt" "$work/debug-fixture-build" "$apktool"
printf '%s  %s\n' 7fd1b2c4315fb29b908dfd714255ddda3a61e971f817318cb3751256b3bb7516 "$work/debug-fixture-build/native-unsigned.apk" | sha256sum -c
"$bt/zipalign" -f 4 "$work/debug-fixture-build/native-unsigned.apk" "$work/debug-fixture-aligned.apk"
"$bt/apksigner" sign --ks "$key" --ks-pass pass:disposable123 --ks-key-alias offline --out "$work/debug-reference.apk" "$work/debug-fixture-aligned.apk"
"$bt/apksigner" verify "$work/debug-reference.apk"
"$bt/aapt" dump badging "$work/debug-reference.apk" | grep -F "package: name='com.shomer.kolh.debug' versionCode='265' versionName='2.65'"

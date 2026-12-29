#!/usr/bin/env bash
# Exact user-supplied APK only; no network, signing or publishing.
set -euo pipefail
src="$(cd -- "$(dirname -- "$0")" && pwd)"
test "$#" = 2
work="$(realpath "$1")"
bt="$(realpath "$2")"
test -f "$work/original.apk"
test -f "$work/apktool.jar"
"$bt/apksigner" verify --print-certs "$work/original.apk" | grep -F 'a40da80a59d170caa950cf15c18c454d47a39b26989d8b640ecd745ba71bf5dc'
python3 "$src/rename_package.py" "$work/original.apk" "$work/apktool.jar" "$work/candidate-unsigned.apk"
"$bt/aapt" dump xmltree "$work/original.apk" AndroidManifest.xml | sed 's/com.android.cts.khl.kiosk/com.shomer.kolh/g' > "$work/expected-manifest.txt"
"$bt/aapt" dump xmltree "$work/candidate-unsigned.apk" AndroidManifest.xml > "$work/actual-manifest.txt"
cmp "$work/expected-manifest.txt" "$work/actual-manifest.txt"
"$bt/aapt" dump resources "$work/original.apk" | sed 's/com.android.cts.khl.kiosk/com.shomer.kolh/g' > "$work/expected-resources.txt"
"$bt/aapt" dump resources "$work/candidate-unsigned.apk" > "$work/actual-resources.txt"
cmp "$work/expected-resources.txt" "$work/actual-resources.txt"
"$bt/aapt" dump badging "$work/candidate-unsigned.apk" > "$work/badging.txt"
grep -F "package: name='com.shomer.kolh' versionCode='253' versionName='2.53'" "$work/badging.txt"
grep -F "launchable-activity: name='com.khl.kiosk.MainMenu'" "$work/badging.txt"
grep -F "sdkVersion:'9'" "$work/badging.txt"
grep -F "targetSdkVersion:'28'" "$work/badging.txt"
! grep -F 'application-debuggable' "$work/badging.txt"
echo 'PASS: original package identity, version, launcher and all manifest components/permissions preserved except installation package.'

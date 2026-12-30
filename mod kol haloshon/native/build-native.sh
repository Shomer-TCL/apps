#!/usr/bin/env bash
# Manual source-only rebuild. No network, production key, publish, or vendor code copies in Git.
set -euo pipefail
src="$(cd -- "$(dirname -- "$0")" && pwd)"
[[ $# = 5 ]] || { echo "usage: build-native.sh exact-2.53.apk android.jar build-tools-dir new-work-dir apktool.jar"; exit 2; }
base="$(realpath "$1")"; platform="$(realpath "$2")"; tools="$(realpath "$3")"; work="$(realpath -m "$4")"; apktool="$(realpath "$5")"
test ! -e "$work";mkdir -p "$work"/{classes,stubs,dex}
printf '%s  %s\n' 1a95cf2a48667d5a1c4e39b61fa41ffabe84362d027d380a3ce4d2f426b1b3fd "$base"|sha256sum -c -
"$tools/apksigner" verify --print-certs "$base" | grep -F '10e9ff9c5eab7e2a12b56eb0a92a012848c3e1953c7ae1a9941cdde2809e3eda'
cd "$src"
mapfile -d '' srcs < <(find src stubs -name '*.java' -print0)
# For local JRE-only checks an explicitly provided ECJ jar can substitute for javac.
if [[ -n "${JAVA_COMPILER_JAR:-}" ]]; then
 java -jar "$JAVA_COMPILER_JAR" -source 1.8 -target 1.8 -classpath "$platform" -nowarn -proc:none -d "$work/classes" "${srcs[@]}"
else
 javac -source 8 -target 8 -classpath "$platform" -proc:none -d "$work/classes" "${srcs[@]}"
fi
python3 - "$work" <<'PY2'
import pathlib,sys,zipfile
p=pathlib.Path(sys.argv[1]);classes=p/'classes'
for name,prefix in [('native.jar','com/shomer/kolh/nativeui/'),('stubs.jar','com/khl/kiosk/')]:
 with zipfile.ZipFile(p/name,'w') as z:
  for f in sorted(classes.rglob('*.class')):
   rel=f.relative_to(classes).as_posix()
   if rel.startswith(prefix):z.write(f,rel)
PY2
"$tools/d8" --min-api 21 --lib "$platform" --classpath "$work/stubs.jar" --output "$work/dex" "$work/native.jar"
test -f "$work/dex/classes.dex"
python3 "$src/patch_apk.py" "$base" "$work/dex/classes.dex" "$work/native-unsigned.apk" "$apktool"
"$tools/aapt" dump badging "$work/native-unsigned.apk" > "$work/badging.txt"
grep -F "package: name='com.shomer.kolh.debug' versionCode='263' versionName='2.63'" "$work/badging.txt"
grep -F "application-label:'Kol Haloshon.debug'" "$work/badging.txt"
grep -F "launchable-activity: name='com.shomer.kolh.nativeui.HomeActivity'" "$work/badging.txt"
grep -F "sdkVersion:'21'" "$work/badging.txt"
grep -F "targetSdkVersion:'28'" "$work/badging.txt"
! grep -F 'application-debuggable' "$work/badging.txt"
"$tools/aapt" dump xmltree "$work/native-unsigned.apk" AndroidManifest.xml > "$work/manifest.txt"
grep -F 'com.shomer.kolh.nativeui.HostedPlayerActivity' "$work/manifest.txt"
grep -F 'com.shomer.kolh.nativeui.PlaybackService' "$work/manifest.txt"
! grep -F 'android.intent.action.PHONE_STATE' "$work/manifest.txt"
! grep -F 'com.khl.kiosk.KhlMediaPlayer' "$work/manifest.txt"
echo 'PASS: isolated debug package, retained target/catalog and exact compiled artifacts; native launcher, player, and internal audio service declared.'

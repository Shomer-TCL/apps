#!/usr/bin/env bash
# Manual-only native candidate QA. Export unsigned synthetic-tested candidate, not release-ready.
set -euo pipefail
src="$(cd -- "$(dirname -- "$0")" && pwd)"
test -n "$RUNNER_TEMP"
base="$(mktemp -d "$RUNNER_TEMP/shomer-kol-XXXXXX")"
chmod 700 "$base"
emulator_pid=
cleanup() {
 status=$?
 trap - EXIT
 if [[ $status != 0 ]]; then
   tail -n 30 "$base/emulator.log" >&2 2>/dev/null || true
   # Isolated emulator is offline; capture only JVM/
   # Android runtime fatal diagnostics, not full system/app logs or screenshots.
   if [[ -n "$emulator_pid" && -x "$base/sdk/platform-tools/adb" ]]; then
     echo 'Failure diagnostic: AndroidRuntime error log (isolated synthetic guest)' >&2
     timeout 15s "$base/sdk/platform-tools/adb" -s emulator-5560 logcat -b crash -d -s AndroidRuntime:E 2>/dev/null | tail -n 100 >&2 || true
   fi
 fi
 if [[ -n "$emulator_pid" ]]; then kill "$emulator_pid" 2>/dev/null || true; wait "$emulator_pid" 2>/dev/null || true; fi
 if [[ -x "$base/sdk/platform-tools/adb" ]]; then "$base/sdk/platform-tools/adb" kill-server >/dev/null 2>&1 || true; fi
 # Build files and ephemeral disposable signing material remain in a fresh runner temp dir.
 rm -rf -- "$base"
 exit "$status"
}
trap cleanup EXIT
mkdir -p "$base/sdk/system-images/android-30/default" "$base/downloads" "$base/avd"
fetch() {
 local url="$1" f="$2" bytes="$3" checksum="$4"
 curl -fsSL --retry 2 --max-time 480 "$url" -o "$f"
 test "$(stat -c %s "$f")" = "$bytes"
 printf '%s  %s\n' "$checksum" "$f" | sha1sum -c
}
cd "$base/downloads"
fetch https://dl.google.com/android/repository/build-tools_r37_linux.zip build-tools.zip 66135704 70954e99f4c3d9d46ee70fa32624672fe7cd6ebe
unzip -q build-tools.zip -d "$base/sdk"
rm build-tools.zip
bt="$base/sdk/android-37.0"
test -x "$bt/aapt"
test -x "$bt/apksigner"
mkdir -p "$base/work"
curl -fsSL --retry 2 --max-time 120 https://github.com/Shomer-TCL/apps/releases/download/kol-halashon-v2.53/shomer-kol-halashon-2.53.apk -o "$base/work/original.apk"
printf '%s  %s\n' 1a95cf2a48667d5a1c4e39b61fa41ffabe84362d027d380a3ce4d2f426b1b3fd "$base/work/original.apk" | sha256sum -c
curl -fsSL --retry 2 --max-time 180 https://dl.google.com/android/repository/platform-30_r03.zip -o platform.zip
printf '%s  %s\n' f3f5b75744dbf6ee6ed3e8174a71e513bfee502d0bc3463ea97e517bff68d84e platform.zip | sha256sum -c
unzip -q platform.zip -d "$base/sdk"
platform="$base/sdk/android-11/android.jar"
test -f "$platform"
curl -fsSL --retry 2 https://repo.maven.apache.org/maven2/net/sf/kxml/kxml2/2.3.0/kxml2-2.3.0.jar -o "$base/work/kxml2.jar"
printf '%s  %s\n' f264dd9f79a1fde10ce5ecc53221eff24be4c9331c830b7d52f2f08a7b633de2 "$base/work/kxml2.jar" | sha256sum -c
mkdir "$base/work/host"
javac -source 8 -target 8 -cp "$base/work/kxml2.jar" -d "$base/work/host" "$src/src/com/shomer/kolh/nativeui/Provider.java" "$src/src/com/shomer/kolh/nativeui/Diagnostics.java" "$src/src/com/shomer/kolh/nativeui/HostedRoute.java" "$src/src/com/shomer/kolh/nativeui/HostedMapping.java" "$src/stubs/com/khl/kiosk/FileData.java" "$src/stubs/com/khl/kiosk/FolderData.java" "$src/tests/android/util/Xml.java" "$src/tests/com/shomer/kolh/nativeui/ProviderTest.java"
java -cp "$base/work/kxml2.jar:$base/work/host" com.shomer.kolh.nativeui.ProviderTest | tee "$base/work/host-proof.txt"
grep -F 'PASS 106 synthetic provider contract checks' "$base/work/host-proof.txt"
curl -fsSL --retry 2 --max-time 120 https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar -o "$base/work/apktool.jar"
bash "$src/build-native.sh" "$base/work/original.apk" "$platform" "$bt" "$base/work/build" "$base/work/apktool.jar"
# Reconstruct exact previously tested 2.64 unsigned payload; sign both with the same
# ephemeral key below to validate the 264 -> 265 Android upgrade.
oldsrc="$base/work/old-debug-source"
git init -q "$oldsrc"
git -C "$oldsrc" fetch --depth 1 https://github.com/Shomer-TCL/apps.git 2e8e0fc454223ebecde9da3416cbc2968dd3ea48
git -C "$oldsrc" checkout -q --detach FETCH_HEAD
test "$(git -C "$oldsrc" rev-parse HEAD)" = 2e8e0fc454223ebecde9da3416cbc2968dd3ea48
bash "$oldsrc/mod kol haloshon/native/build-native.sh" "$base/work/original.apk" "$platform" "$bt" "$base/work/old-debug-build" "$base/work/apktool.jar"
printf '%s  %s\n' 0b111930b9c541f2fc4729e71e09997668765ccd6bdb92f8511b1dfe720595d8 "$base/work/old-debug-build/native-unsigned.apk" | sha256sum -c

# Build the test-only instrumentation APK from its separate source; this is never exported.
mkdir "$base/work/qa-classes" "$base/work/qa-dex"
javac -source 8 -target 8 -cp "$platform" -d "$base/work/qa-classes" "$src/qa/Journey.java"
jar cf "$base/work/qa.jar" -C "$base/work/qa-classes" .
"$bt/d8" --min-api 21 --lib "$platform" --output "$base/work/qa-dex" "$base/work/qa.jar"
"$bt/aapt" package -f -M "$src/qa/AndroidManifest.xml" -I "$platform" -F "$base/work/qa-unsigned.apk"
(cd "$base/work/qa-dex"; zip -q "$base/work/qa-unsigned.apk" classes.dex)
fetch https://dl.google.com/android/repository/platform-tools_r37.0.4-linux.zip platform-tools.zip 9562182 ea47cb02c83c6194957d618fe62c3d68bccd7f38
fetch https://dl.google.com/android/repository/emulator-linux_x64-17302827.zip emulator.zip 353694848 353722f5ea175d007df3dab42df06b362f51bead
fetch https://dl.google.com/android/repository/sys-img/android/x86_64-30_r11.zip image.zip 676379777 5e4de3946d46f88856c35efcc4d797b381456347
unzip -q platform-tools.zip -d "$base/sdk"
unzip -q emulator.zip -d "$base/sdk"
unzip -q image.zip -d "$base/sdk/system-images/android-30/default"
rm platform-tools.zip emulator.zip image.zip
# AOSP image, no accounts, no paid service, no physical device.
export ANDROID_HOME="$base/sdk" ANDROID_SDK_ROOT="$base/sdk" ANDROID_AVD_HOME="$base/avd"
export ANDROID_SERIAL=emulator-5560
export ADB="$base/sdk/platform-tools/adb"
emu="$base/sdk/emulator/emulator"
test -c /dev/kvm
sudo chgrp "$(id -gn)" /dev/kvm
sudo chmod g+rw /dev/kvm
mkdir -p "$base/avd/shomer-offline.avd"
cat > "$base/avd/shomer-offline.ini" <<AVD
avd.ini.encoding=UTF-8
path=$base/avd/shomer-offline.avd
path.rel=avd/shomer-offline.avd
target=android-30
AVD
cat > "$base/avd/shomer-offline.avd/config.ini" <<'AVD'
AvdId=shomer-offline
avd.ini.displayname=Shomer Offline Flip 2
avd.ini.encoding=UTF-8
abi.type=x86_64
image.sysdir.1=system-images/android-30/default/x86_64/
tag.display=Default Android System Image
tag.id=default
target=android-30
hw.cpu.arch=x86_64
hw.cpu.ncore=2
hw.ramSize=2048
hw.lcd.width=240
hw.lcd.height=320
hw.lcd.density=120
hw.keyboard=yes
hw.keyboard.lid=no
hw.dPad=yes
hw.mainKeys=yes
hw.touchScreen=no
hw.gpu.enabled=yes
hw.gpu.mode=swiftshader_indirect
hw.audioInput=no
hw.audioOutput=no
hw.camera.back=none
hw.camera.front=none
hw.gps=no
hw.sdCard=no
disk.dataPartition.size=2048M
PlayStore.enabled=false
showDeviceFrame=no
skin.name=240x320
skin.path=240x320
AVD
"$ADB" start-server
"$emu" -avd shomer-offline -port 5560 -accel on -no-window -no-audio -no-boot-anim -gpu swiftshader_indirect -no-snapshot -wipe-data -no-metrics -no-sim -camera-back none -camera-front none -dns-server 127.0.0.1 >"$base/emulator.log" 2>&1 &
emulator_pid=$!
timeout 180s "$ADB" wait-for-device
for ((try=0;try<120;try++)); do
 if [[ $(timeout 10s "$ADB" shell getprop sys.boot_completed | tr -d '\r' || true) == 1 ]]; then break; fi
 sleep 2
done
[[ $(timeout 10s "$ADB" shell getprop sys.boot_completed | tr -d '\r') == 1 ]]
[[ $(timeout 10s "$ADB" shell getprop ro.build.version.sdk | tr -d '\r') == 30 ]]
# AOSP can close adbd's transport briefly after boot completion or a root restart.
# Retry only the isolated guest connection, and fail closed without verified root.
root_ready=0
for ((attempt=1;attempt<=8;attempt++)); do
  timeout 15s "$ADB" wait-for-device || continue
  if timeout 10s "$ADB" shell 'test "$(id -u)" = 0'; then root_ready=1; break; fi
  timeout 15s "$ADB" root || true
  sleep 3
done
[[ "$root_ready" == 1 ]]
"$ADB" shell 'test "$(id -u)" = 0'
"$ADB" shell 'svc wifi disable; svc data disable; cmd connectivity airplane-mode enable' || true
# Fail closed: guest cannot reach any non-loopback service, including both IP
# versions. No lecture is selected and no playback is activated in the UI test.
"$ADB" shell 'iptables -w 10 -I OUTPUT 1 ! -o lo -j REJECT && ip6tables -w 10 -I OUTPUT 1 ! -o lo -j REJECT'
fence() {
  "$ADB" shell 'iptables -w 10 -C OUTPUT ! -o lo -j REJECT && ip6tables -w 10 -C OUTPUT ! -o lo -j REJECT'
  # Require the reject as the first rule in both families, not merely somewhere in OUTPUT.
  local v4 v6
  v4=$("$ADB" shell 'iptables -w 10 -S OUTPUT' | tr -d '\r' | awk '/^-A OUTPUT / && !seen {print; seen=1}')
  v6=$("$ADB" shell 'ip6tables -w 10 -S OUTPUT' | tr -d '\r' | awk '/^-A OUTPUT / && !seen {print; seen=1}')
  [[ "$v4" == '-A OUTPUT ! -o lo -j REJECT'* && "$v6" == '-A OUTPUT ! -o lo -j REJECT'* ]]
}
fence
echo 'PASS: guest external IPv4/IPv6 egress denied before APK install.'
"$ADB" shell input keyevent KEYCODE_WAKEUP
"$ADB" shell wm dismiss-keyguard
"$ADB" shell wm size 240x320
for setting in window_animation_scale transition_animation_scale animator_duration_scale; do
 "$ADB" shell settings put global "$setting" 0
done
# Ephemeral per-run signing; test key and signed test binaries never exported.
keytool -genkeypair -alias offline -keystore "$base/local-test.jks" -storepass disposable123 -keypass disposable123 -dname 'CN=Disposable Offline Native UI Test' -keyalg RSA -keysize 2048 -validity 2 -storetype PKCS12 >/dev/null
chmod 600 "$base/local-test.jks"
for f in native qa; do
  input="$base/work/qa-unsigned.apk"; [[ "$f" != native ]] || input="$base/work/build/native-unsigned.apk"
  "$bt/zipalign" -f 4 "$input" "$base/$f-aligned.apk"
  "$bt/apksigner" sign --ks "$base/local-test.jks" --ks-pass pass:disposable123 --ks-key-alias offline --out "$base/$f-test.apk" "$base/$f-aligned.apk"
  "$bt/apksigner" verify "$base/$f-test.apk"
done
sha256sum "$base/work/build/native-unsigned.apk" "$base/native-aligned.apk" "$base/native-test.apk" > "$base/before-test.sha256"
fence
# Install the exact public production 0.1.0 reference alongside debug.
curl -fsSL --retry 2 --max-time 120 https://github.com/Shomer-TCL/apps/releases/download/kol-halashon-v0.1.0/shomer-kol-haloshon-0.1.0.apk -o "$base/stable-reference.apk"
printf '%s  %s\n' 5194c855c0cdcd03acf6672ca4dbd4c82aad383dbab7b70e08c4b9cadf6ed4b8 "$base/stable-reference.apk" | sha256sum -c
"$bt/apksigner" verify --print-certs "$base/stable-reference.apk" | grep -F '10e9ff9c5eab7e2a12b56eb0a92a012848c3e1953c7ae1a9941cdde2809e3eda'
"$bt/aapt" dump badging "$base/stable-reference.apk" | grep -F "package: name='com.shomer.kolh' versionCode='1' versionName='0.1.0'"
"$ADB" install -g "$base/stable-reference.apk"
"$bt/zipalign" -f 4 "$base/work/old-debug-build/native-unsigned.apk" "$base/old-debug-aligned.apk"
"$bt/apksigner" sign --ks "$base/local-test.jks" --ks-pass pass:disposable123 --ks-key-alias offline --out "$base/old-debug-test.apk" "$base/old-debug-aligned.apk"
"$bt/apksigner" verify "$base/old-debug-test.apk"
"$ADB" install -g "$base/old-debug-test.apk"
"$ADB" shell dumpsys package com.shomer.kolh.debug | grep -F 'versionCode=264'
"$ADB" shell 'mkdir -p /data/data/com.shomer.kolh.debug/files /sdcard/Music/KolHalashon.debug /sdcard/Movies/KolHalashon.debug; echo debug-private > /data/data/com.shomer.kolh.debug/files/upgrade-sentinel; echo debug-public > /sdcard/Music/KolHalashon.debug/upgrade.txt; echo debug-public > /sdcard/Movies/KolHalashon.debug/upgrade.txt'
uid_before=$("$ADB" shell stat -c %u /data/data/com.shomer.kolh.debug | tr -d '\r')
"$ADB" install -r -g "$base/native-test.apk"
"$ADB" shell dumpsys package com.shomer.kolh.debug | grep -F 'versionCode=265'
test "$uid_before" = "$("$ADB" shell stat -c %u /data/data/com.shomer.kolh.debug | tr -d '\r')"
"$ADB" shell cat /data/data/com.shomer.kolh.debug/files/upgrade-sentinel | grep -Fx debug-private
echo 'PASS: exact prior 2.64 to 2.65 update kept UID and private sentinel.'
"$ADB" shell pm path com.shomer.kolh | grep -F package:
"$ADB" shell pm path com.shomer.kolh.debug | grep -F package:
"$ADB" shell 'mkdir -p /sdcard/Music/KolHalashon /sdcard/Movies/KolHalashon /data/data/com.shomer.kolh/files; echo stable-sentinel > /sdcard/Music/KolHalashon/stable.txt; echo stable-sentinel > /sdcard/Movies/KolHalashon/stable.txt; echo stable-private > /data/data/com.shomer.kolh/files/private-sentinel'
"$ADB" install "$base/qa-test.apk"
fence
echo "PASS: both guest egress fences remain first after installation."
"$ADB" shell wm density 120
# Generate original silent audio and plain-color test video locally. No external
# music, images, video, or audio is retrieved, and no real provider URL is played.
ffmpeg -nostdin -loglevel error -f lavfi -i anullsrc=r=44100:cl=mono -t 90 -c:a libmp3lame -b:a 64k "$base/synthetic.mp3"
ffmpeg -nostdin -loglevel error -f lavfi -i color=c=0x173455:s=240x180:r=15 -t 90 -c:v libx264 -profile:v baseline -g 15 -keyint_min 15 -sc_threshold 0 -pix_fmt yuv420p -movflags +faststart "$base/synthetic.mp4"
"$ADB" shell "mkdir -p '/sdcard/Music/KolHalashon.debug/Audio QA' '/sdcard/Movies/KolHalashon.debug/Video QA'"
"$ADB" push "$base/synthetic.mp3" '/sdcard/Music/KolHalashon.debug/Audio QA/Synthetic audio.mp3'
"$ADB" push "$base/synthetic.mp4" '/sdcard/Movies/KolHalashon.debug/Video QA/Synthetic video.mp4'
for mode in seed journey resume; do
  fence
  "$ADB" shell am force-stop com.shomer.kolh.debug
  "$ADB" shell am force-stop com.shomer.kolh.nativeqa
  timeout 240s "$ADB" shell am instrument -w -r -e mode "$mode" com.shomer.kolh.nativeqa/com.shomer.kolh.nativeqa.Journey | tee "$base/$mode-result.txt"
  grep -Eq 'PASS [0-9]+ native synthetic checks' "$base/$mode-result.txt"
  grep -F 'INSTRUMENTATION_CODE: -1' "$base/$mode-result.txt"
done
"$ADB" shell am force-stop com.shomer.kolh.debug
fence
sha256sum -c "$base/before-test.sha256"
if "$ADB" logcat -b crash -d -s AndroidRuntime:E | grep -F 'Process: com.shomer.kolh.debug'; then echo 'App crash in synthetic journey' >&2;exit 1;fi
# Verify the exact bundled database survived initial native installation, not merely APK packaging.
python3 - "$base/work/original.apk" "$base" <<'PY2'
import hashlib,sys,zipfile
from pathlib import Path
with zipfile.ZipFile(sys.argv[1]) as z:
 (Path(sys.argv[2])/'catalog-hash').write_text(hashlib.sha256(z.read('assets/AndroidKhlDb.mp3')).hexdigest())
PY2
"$ADB" shell sha256sum /data/data/com.shomer.kolh.debug/databases/AndroidKhlDb.sqlite | grep -F "$(cat "$base/catalog-hash")"
"$ADB" shell cat /sdcard/Music/KolHalashon/stable.txt | grep -Fx stable-sentinel
"$ADB" shell cat /sdcard/Movies/KolHalashon/stable.txt | grep -Fx stable-sentinel
"$ADB" shell pm path com.shomer.kolh | grep -F package:
"$ADB" shell cat /data/data/com.shomer.kolh/files/private-sentinel | grep -Fx stable-private
"$ADB" shell cat /data/data/com.shomer.kolh.debug/files/upgrade-sentinel | grep -Fx debug-private
"$ADB" shell cat /sdcard/Music/KolHalashon.debug/upgrade.txt | grep -Fx debug-public
"$ADB" shell cat /sdcard/Movies/KolHalashon.debug/upgrade.txt | grep -Fx debug-public
# Host-only metadata diagnostic; source-generated SOAP bodies are fixed public queries.
# Guest remains fenced throughout. No media URLs/files are requested or saved.
mkdir -p "$base/wire"
for op in GetFolderChildrenList FolderID FolderPath SearchParasha SearchTopic-Hebrew SearchRabbi-Hebrew SearchTopic-Hebrew-selected SearchTopic-DafArchive SearchTopic-HHArchive SearchDafYomi SearchHH SearchMoadim SearchParashaShort SearchMoadimShort GetLiveVideoListWithAccessCode2-archive GetLiveVideoListWithAccessCode2-now GetNewLiveAudioList2-archive GetNewLiveAudioList2-now; do
  "$ADB" pull "/data/data/com.shomer.kolh.debug/files/wire-$op.xml" "$base/wire/wire-$op.xml"
done
fence
echo "Debug diagnostic identity conversion: external provider diagnostics intentionally not repeated; guest remains fenced."
mkdir -p "$RUNNER_TEMP/kol-native-proof"
cp "$base/work/build/native-unsigned.apk" "$RUNNER_TEMP/kol-native-proof/shomer-kol-native-2.65-debug-unsigned-testing.apk"
python3 - "$base" "$RUNNER_TEMP/kol-native-proof" <<'PY3'
import hashlib,json,os,re,sys
from pathlib import Path
base=Path(sys.argv[1]);out=Path(sys.argv[2])
apk=out/'shomer-kol-native-2.65-debug-unsigned-testing.apk'
counts={stage:int(re.search(r'PASS (\d+) native synthetic checks',(base/f'{stage}-result.txt').read_text()).group(1)) for stage in ('seed','journey','resume')}
proof={'source_commit':os.environ['GITHUB_SHA'],'version':'2.65','package':'com.shomer.kolh.debug','stable_side_by_side_verified':True,'stable_reference_sha256':'5194c855c0cdcd03acf6672ca4dbd4c82aad383dbab7b70e08c4b9cadf6ed4b8','version_code':265,'legacy_identity_isolated':True,'hosted_debug_trial':True,'upgrade_from_264_verified':True,'old_debug_unsigned_sha256':'0b111930b9c541f2fc4729e71e09997668765ccd6bdb92f8511b1dfe720595d8','legacy_audio_removed':True,'diagnostic_export_verified':True,'candidate_sha256':hashlib.sha256(apk.read_bytes()).hexdigest(),'size':apk.stat().st_size,'offline_egress_denied':True,'host_provider_checks':106,'native_counts':counts,'catalog_preserved':True,'real_provider_playback_verified':False,'release_ready':False,'scope':'synthetic data, locally generated silence and plain-color video only; real provider server playback unverified; local HTML media fixture only'}
(out/'proof.json').write_text(json.dumps(proof,indent=2)+'\n')
print(json.dumps(proof,indent=2))
PY3

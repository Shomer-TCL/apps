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
javac -source 8 -target 8 -cp "$base/work/kxml2.jar" -d "$base/work/host" "$src/src/com/shomer/kolh/nativeui/Provider.java" "$src/src/com/shomer/kolh/nativeui/LiveHls.java" "$src/src/com/shomer/kolh/nativeui/HostedRoute.java" "$src/stubs/com/khl/kiosk/FileData.java" "$src/stubs/com/khl/kiosk/FolderData.java" "$src/tests/android/util/Xml.java" "$src/tests/com/shomer/kolh/nativeui/ProviderTest.java"
java -cp "$base/work/kxml2.jar:$base/work/host" com.shomer.kolh.nativeui.ProviderTest | tee "$base/work/host-proof.txt"
grep -F 'PASS 87 synthetic provider contract checks' "$base/work/host-proof.txt"
curl -fsSL --retry 2 --max-time 120 https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar -o "$base/work/apktool.jar"
bash "$src/build-native.sh" "$base/work/original.apk" "$platform" "$bt" "$base/work/build" "$base/work/apktool.jar"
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
# Use exact signed debug while available, else reconstruct a pinned source
# fixture using the same disposable test signing key. Never publish it.
bash "$src/qa/debug-reference.sh" "$base" "$base/work/original.apk" "$platform" "$bt" "$base/work/apktool.jar" "$base/local-test.jks" https://github.com/Shomer-TCL/apps.git
"$ADB" install -g "$base/debug-reference.apk"
# Rebuild exact previously shipped 0.1.0 unsigned payload with disposable signer
# to verify an actual in-place stable upgrade, not just side-by-side.
oldsrc="$base/work/old-stable-source"; git init -q "$oldsrc"
git -C "$oldsrc" fetch --depth 1 https://github.com/Shomer-TCL/apps.git cab9e4a13b036f6c075cf2e6508edf9c8a6520ba
git -C "$oldsrc" checkout -q --detach FETCH_HEAD
test "$(git -C "$oldsrc" rev-parse HEAD)" = cab9e4a13b036f6c075cf2e6508edf9c8a6520ba
bash "$oldsrc/mod kol haloshon/native/build-native.sh" "$base/work/original.apk" "$platform" "$bt" "$base/work/old-stable-build" "$base/work/apktool.jar"
printf '%s  %s\n' 3ffe61dcf565a44d54d5cd1c885b94e1ac28c4eb8c942d16851e2a9f9c4bc205 "$base/work/old-stable-build/native-unsigned.apk" | sha256sum -c
"$bt/zipalign" -f 4 "$base/work/old-stable-build/native-unsigned.apk" "$base/old-stable-aligned.apk"
"$bt/apksigner" sign --ks "$base/local-test.jks" --ks-pass pass:disposable123 --ks-key-alias offline --out "$base/old-stable-test.apk" "$base/old-stable-aligned.apk"
"$ADB" install -g "$base/old-stable-test.apk"
"$ADB" shell dumpsys package com.shomer.kolh | grep -F 'versionCode=1 '
"$ADB" shell 'mkdir -p /data/data/com.shomer.kolh/files /sdcard/Music/KolHalashon /sdcard/Movies/KolHalashon; echo stable-private > /data/data/com.shomer.kolh/files/upgrade-sentinel; echo stable-public > /sdcard/Music/KolHalashon/.upgrade.txt; echo stable-public > /sdcard/Movies/KolHalashon/.upgrade.txt'
uid_before=$("$ADB" shell stat -c %u /data/data/com.shomer.kolh | tr -d '\r')
"$ADB" install -r -g "$base/native-test.apk"
"$ADB" shell dumpsys package com.shomer.kolh | grep -F 'versionCode=2 '
test "$uid_before" = "$("$ADB" shell stat -c %u /data/data/com.shomer.kolh | tr -d '\r')"
"$ADB" shell cat /data/data/com.shomer.kolh/files/upgrade-sentinel | grep -Fx stable-private
echo "PASS: stable 0.1.0 to 0.1.1 in-place update preserved UID and data."
"$ADB" shell pm path com.shomer.kolh | grep -F package:
"$ADB" shell pm path com.shomer.kolh.debug | grep -F package:
"$ADB" shell 'mkdir -p /sdcard/Music/KolHalashon.debug /sdcard/Movies/KolHalashon.debug; echo debug-sentinel > /sdcard/Music/KolHalashon.debug/debug.txt; echo debug-sentinel > /sdcard/Movies/KolHalashon.debug/debug.txt'
"$ADB" install "$base/qa-test.apk"
fence
echo "PASS: both guest egress fences remain first after installation."
"$ADB" shell wm density 120
# Generate original silent audio and plain-color test video locally. No external
# music, images, video, or audio is retrieved, and no real provider URL is played.
ffmpeg -nostdin -loglevel error -f lavfi -i anullsrc=r=44100:cl=mono -t 90 -c:a libmp3lame -b:a 64k "$base/synthetic.mp3"
ffmpeg -nostdin -loglevel error -f lavfi -i color=c=0x173455:s=240x180:r=15 -t 90 -c:v libx264 -profile:v baseline -g 15 -keyint_min 15 -sc_threshold 0 -pix_fmt yuv420p -movflags +faststart "$base/synthetic.mp4"
"$ADB" shell "mkdir -p '/sdcard/Music/KolHalashon/Audio QA' '/sdcard/Movies/KolHalashon/Video QA'"
"$ADB" push "$base/synthetic.mp3" '/sdcard/Music/KolHalashon/Audio QA/Synthetic audio.mp3'
"$ADB" push "$base/synthetic.mp4" '/sdcard/Movies/KolHalashon/Video QA/Synthetic video.mp4'
# Actual native HLS decoder test on guest loopback, with only locally generated
# silence and a plain color (no remote media). Raw AAC includes HLS timestamp ID3.
mkdir -p "$base/hls/audio" "$base/hls/video"
ffmpeg -nostdin -loglevel error -f lavfi -i color=c=0x173455:s=240x180:r=15 -f lavfi -i anullsrc=r=44100:cl=mono -t 14 -c:v libx264 -profile:v baseline -g 30 -keyint_min 30 -sc_threshold 0 -pix_fmt yuv420p -c:a aac -b:a 48k -f hls -hls_time 2 -hls_list_size 0 -hls_segment_filename "$base/hls/video/seg%03d.ts" "$base/hls/video/playlist.m3u8"
ffmpeg -nostdin -loglevel error -f lavfi -i anullsrc=r=44100:cl=mono -t 14 -c:a aac -b:a 48k -f segment -segment_time 2 -segment_format adts -segment_list_type m3u8 -segment_list "$base/hls/audio/playlist.m3u8" "$base/hls/audio/seg%03d.aac"
python3 - "$base/hls/audio" <<'PYHLS'
import struct,sys
from pathlib import Path
root=Path(sys.argv[1]);moment=0.0;duration=0.0
def ss(n):return bytes(((n>>21)&127,(n>>14)&127,(n>>7)&127,n&127))
playlist=root/'playlist.m3u8';lines=playlist.read_text().splitlines()
for line in lines:
 if line.startswith('#EXTINF:'):duration=float(line.split(':',1)[1].split(',')[0])
 elif line.endswith('.aac'):
  file=root/Path(line).name; payload=b'com.apple.streaming.transportStreamTimestamp\0'+struct.pack('>Q',round(moment*90000))
  frame=b'PRIV'+ss(len(payload))+b'\0\0'+payload
  file.write_bytes(b'ID3\x04\x00\x00'+ss(len(frame))+frame+file.read_bytes());moment+=duration
playlist.write_text('\n'.join(Path(line).name if line.endswith('.aac') else line for line in lines)+'\n')
PYHLS
"$ADB" shell mkdir -p /sdcard/Download/KolHlsQA/audio /sdcard/Download/KolHlsQA/video
"$ADB" push "$base/hls/audio/." /sdcard/Download/KolHlsQA/audio/
"$ADB" push "$base/hls/video/." /sdcard/Download/KolHlsQA/video/

for mode in seed journey resume; do
  fence
  "$ADB" shell am force-stop com.shomer.kolh
  "$ADB" shell am force-stop com.shomer.kolh.nativeqa
  timeout 240s "$ADB" shell am instrument -w -r -e mode "$mode" com.shomer.kolh.nativeqa/com.shomer.kolh.nativeqa.Journey | tee "$base/$mode-result.txt"
  grep -Eq 'PASS [0-9]+ native synthetic checks' "$base/$mode-result.txt"
  grep -F 'INSTRUMENTATION_CODE: -1' "$base/$mode-result.txt"
done
"$ADB" shell am force-stop com.shomer.kolh
fence
sha256sum -c "$base/before-test.sha256"
if "$ADB" logcat -b crash -d -s AndroidRuntime:E | grep -F 'Process: com.shomer.kolh'; then echo 'App crash in synthetic journey' >&2;exit 1;fi
# Verify the exact bundled database survived initial native installation, not merely APK packaging.
python3 - "$base/work/original.apk" "$base" <<'PY2'
import hashlib,sys,zipfile
from pathlib import Path
with zipfile.ZipFile(sys.argv[1]) as z:
 (Path(sys.argv[2])/'catalog-hash').write_text(hashlib.sha256(z.read('assets/AndroidKhlDb.mp3')).hexdigest())
PY2
"$ADB" shell sha256sum /data/data/com.shomer.kolh/databases/AndroidKhlDb.sqlite | grep -F "$(cat "$base/catalog-hash")"
"$ADB" shell cat /sdcard/Music/KolHalashon.debug/debug.txt | grep -Fx debug-sentinel
"$ADB" shell cat /sdcard/Movies/KolHalashon.debug/debug.txt | grep -Fx debug-sentinel
"$ADB" shell pm path com.shomer.kolh.debug | grep -F package:
# Host-only metadata diagnostic; source-generated SOAP bodies are fixed public queries.
# Guest remains fenced throughout. No media URLs/files are requested or saved.
mkdir -p "$base/wire"
for op in GetFolderChildrenList FolderID FolderPath SearchParasha SearchTopic-Hebrew SearchRabbi-Hebrew SearchTopic-Hebrew-selected SearchTopic-DafArchive SearchTopic-HHArchive SearchDafYomi SearchHH SearchMoadim SearchParashaShort SearchMoadimShort GetLiveVideoListWithAccessCode2-archive GetLiveVideoListWithAccessCode2-now GetNewLiveAudioList2-archive GetNewLiveAudioList2-now; do
  "$ADB" pull "/data/data/com.shomer.kolh/files/wire-$op.xml" "$base/wire/wire-$op.xml"
done
fence
"$ADB" shell cat /data/data/com.shomer.kolh/files/upgrade-sentinel | grep -Fx stable-private
"$ADB" shell cat /sdcard/Music/KolHalashon/.upgrade.txt | grep -Fx stable-public
"$ADB" shell cat /sdcard/Movies/KolHalashon/.upgrade.txt | grep -Fx stable-public
echo "Production identity update: guest remains fenced."
mkdir -p "$RUNNER_TEMP/kol-native-proof"
cp "$base/work/build/native-unsigned.apk" "$RUNNER_TEMP/kol-native-proof/shomer-kol-native-0.1.1-production-unsigned-testing.apk"
python3 - "$base" "$RUNNER_TEMP/kol-native-proof" <<'PY3'
import hashlib,json,os,re,sys
from pathlib import Path
base=Path(sys.argv[1]);out=Path(sys.argv[2])
apk=out/'shomer-kol-native-0.1.1-production-unsigned-testing.apk'
counts={stage:int(re.search(r'PASS (\d+) native synthetic checks',(base/f'{stage}-result.txt').read_text()).group(1)) for stage in ('seed','journey','resume')}
proof={'source_commit':os.environ['GITHUB_SHA'],'version':'0.1.1','package':'com.shomer.kolh','debug_side_by_side_verified':True,'stable_upgrade_verified':True,'version_code':2,'legacy_dex_resources_preserved':True,'candidate_sha256':hashlib.sha256(apk.read_bytes()).hexdigest(),'size':apk.stat().st_size,'offline_egress_denied':True,'host_provider_checks':87,'native_counts':counts,'catalog_preserved':True,'real_provider_playback_verified':False,'release_ready':False,'scope':'synthetic data, locally generated silence and plain-color video only; all provider-server media/legacy WebView behavior unverified'}
(out/'proof.json').write_text(json.dumps(proof,indent=2)+'\n')
print(json.dumps(proof,indent=2))
PY3

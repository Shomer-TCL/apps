#!/usr/bin/env bash
# Manual-only exact previous modified APK → new helper-only candidate. Guest never accesses the network.
set -euo pipefail
src="$(cd -- "$(dirname -- "$0")" && pwd)"
test -n "$RUNNER_TEMP"
base="$(mktemp -d "$RUNNER_TEMP/shomer-kol-XXXXXX")"
chmod 700 "$base"
proof="$RUNNER_TEMP/kol-v2-proof"; mkdir -p "$proof"
echo "source_commit=$(git rev-parse HEAD)" > "$proof/baseline.txt"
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
     # Only screenshots explicitly written by the isolated synthetic fixture.
     for pic in failure home-light home-dark native-options-selection native-page-controls drawer-scroll route-results settings-dark player-dark pdf-dark; do
       timeout 8s "$base/sdk/platform-tools/adb" -s emulator-5560 pull "/data/data/com.shomer.kolh2/files/qa-$pic.png" "$proof/qa-$pic.png" >/dev/null 2>&1 || true
     done
   fi
 fi
 if [[ -n "$emulator_pid" ]]; then kill "$emulator_pid" 2>/dev/null || true; wait "$emulator_pid" 2>/dev/null || true; fi
 if [[ -x "$base/sdk/platform-tools/adb" ]]; then "$base/sdk/platform-tools/adb" kill-server >/dev/null 2>&1 || true; fi
 # Build files and ephemeral disposable signing material remain in a fresh runner temp dir.
 for attempt in 1 2 3; do rm -rf -- "$base" && break; sleep 1; done || true
 exit "$status"
}
trap cleanup EXIT
mkdir -p "$base/sdk/system-images/android-30/default" "$base/downloads" "$base/avd"
# Cache only checksum-verified public tools and upstream OSS WebView.
public_cache="${PUBLIC_DEPS_CACHE:-$base/public-deps}"
mkdir -p "$public_cache"
fetch256() {
 local url="$1" f="$2" checksum="$3" saved="$public_cache/$2"
 if ! printf '%s  %s\n' "$checksum" "$saved" | sha256sum -c --status; then
   rm -f "$saved" "$saved.partial"
   if ! curl -fsSL --retry 2 --max-time 480 "$url" -o "$saved.partial"; then
     # Maven Central repository aliases, followed by its Google-hosted mirror.
     # Only the exact SHA-256-pinned ECJ artifact may use these alternatives.
     if [[ "$url" == https://repo.maven.apache.org/maven2/* && "$f" == ecj.jar ]]; then
       path="${url#https://repo.maven.apache.org/maven2/}"
       if ! curl -fsSL --retry 1 --max-time 120 "https://repo1.maven.org/maven2/$path" -o "$saved.partial"; then
         curl -fsSL --retry 1 --max-time 120 "https://maven-central.storage-download.googleapis.com/maven2/$path" -o "$saved.partial"
       fi
     else
       return 1
     fi
   fi
   printf '%s  %s\n' "$checksum" "$saved.partial" | sha256sum -c
   mv "$saved.partial" "$saved"
 fi
 cp "$saved" "$f"
}
fetch() {
 local url="$1" f="$2" bytes="$3" checksum="$4"
 local saved="$public_cache/$f"
 if ! [[ -f "$saved" && "$(stat -c %s "$saved")" == "$bytes" ]] || ! printf '%s  %s\n' "$checksum" "$saved" | sha1sum -c --status; then
   rm -f "$saved" "$saved.partial"
   curl -fsSL --retry 2 --max-time 480 "$url" -o "$saved.partial"
   test "$(stat -c %s "$saved.partial")" = "$bytes"
   printf '%s  %s\n' "$checksum" "$saved.partial" | sha1sum -c
   mv "$saved.partial" "$saved"
 fi
 cp "$saved" "$f"
}
cd "$base/downloads"
fetch https://dl.google.com/android/repository/build-tools_r37_linux.zip build-tools.zip 66135704 70954e99f4c3d9d46ee70fa32624672fe7cd6ebe
unzip -q build-tools.zip -d "$base/sdk"
rm build-tools.zip
bt="$base/sdk/android-37.0"
test -x "$bt/aapt"
test -x "$bt/apksigner"
mkdir -p "$base/work"
# Immutable publicly released *modified* previous APK, never the original XAPK.
curl -fsSL --retry 2 --max-time 120 https://github.com/Shomer-TCL/apps/releases/download/kol-halashon-v2-v0.0.2/shomer-kol-haloshon-v2-0.0.2.apk -o "$base/work/prior.apk"
printf '%s  %s\n' f236a900e010a0c80ae46ac985fa423e5a76dc0e2927949fe14244d92de4b1d5 "$base/work/prior.apk" | sha256sum -c
"$bt/apksigner" verify --min-sdk-version 29 --print-certs "$base/work/prior.apk" | grep -F '10e9ff9c5eab7e2a12b56eb0a92a012848c3e1953c7ae1a9941cdde2809e3eda'
fetch256 https://dl.google.com/android/repository/platform-30_r03.zip platform.zip f3f5b75744dbf6ee6ed3e8174a71e513bfee502d0bc3463ea97e517bff68d84e
unzip -q platform.zip -d "$base/sdk"
platform="$base/sdk/android-11/android.jar"
if [[ -n "${RETEST_SPEC:-}" && "$RETEST_SPEC" != kolv2-navigation ]]; then
  # Immutable failed-fixture run retained the exact candidate. Reuse it
  # unchanged; do not rebuild/sign anything with the production key.
  repo=Shomer-TCL/apps
  [[ "$RETEST_SPEC" =~ ^kolv2-navigation-retest:([0-9]+):([0-9]+):([a-f0-9]{64}):([a-f0-9]{40})$ ]]
  run="${BASH_REMATCH[1]}"; artifact="${BASH_REMATCH[2]}"; expected="${BASH_REMATCH[3]}"; source="${BASH_REMATCH[4]}"
  test -n "${GH_TOKEN:-}"
  gh api "repos/$repo/actions/artifacts/$artifact" > "$base/work/retest-artifact.json"
  jq -e --arg source "$source" --argjson run "$run" --argjson artifact "$artifact" '.id==$artifact and .expired==false and .workflow_run.id==$run and .workflow_run.head_sha==$source and (.name|startswith("kol-v2-navigation-proof-"+$source+"-"))' "$base/work/retest-artifact.json" >/dev/null
  name=$(jq -r .name "$base/work/retest-artifact.json")
  mkdir -p "$base/work/retained"
  gh run download "$run" -R "$repo" -n "$name" -D "$base/work/retained"
  (cd "$base/work/retained"; sha256sum -c candidate.sha256)
  printf '%s  %s\n' "$expected" "$base/work/retained/kolh2-0.0.3-unsigned-candidate.apk" | sha256sum -c
  grep -Fx "source_commit=$source" "$base/work/retained/baseline.txt"
  grep -F 'PASS reassembled original engine round-trip: all classes/methods bytecode text unchanged except two verified guards and one dedicated pre-IME Back override' "$base/work/retained/baseline.txt"
  grep -Fx 'PASS unchanged prior runtime entries: 586' "$base/work/retained/baseline.txt"
  # Check this retest has only fixture/workflow/docs changes relative to the
  # exact retained build. Public source, no GitHub credential needed.
  git -C "$src" fetch --no-tags origin "$source"
  git -C "$src" diff --name-only "$source" HEAD > "$base/work/retest-paths"
  python3 - "$base/work/retest-paths" <<'PYFIXTURE'
from pathlib import Path
import sys
allowed={'.github/workflows/kol-halashon.yml','.github/workflows/kol-v2-navigation.yml','mod kol haloshon v2/navigation-ci.sh','mod kol haloshon v2/qa/Journey.java','mod kol haloshon v2/NAVIGATION-003.md'}
actual=set(Path(sys.argv[1]).read_text().splitlines())
assert actual<=allowed,actual-allowed
print('PASS retest source differs only in fixture, workflow, docs:',sorted(actual))
PYFIXTURE
  cp "$base/work/retained/kolh2-0.0.3-unsigned-candidate.apk" "$base/work/diagnostic.apk"
  echo "PASS reused exact candidate $expected from prior run $run source $source artifact $artifact, no APK rebuild" | tee -a "$proof/baseline.txt"
else
  fetch256 https://repo.maven.apache.org/maven2/org/eclipse/jdt/ecj/3.42.0/ecj-3.42.0.jar ecj.jar 29f6d3918ee02db4400c103bc25dd90a22491c3a395867d9393070cb96a7dd29
  fetch256 https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar apktool.jar dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423
  cp ecj.jar apktool.jar "$base/work/"
  mkdir -p "$base/work/host-test"
  javac -d "$base/work/host-test" "$src/src/com/shomer/kolh2/nativeui/BoundedEvents.java" "$src/qa/BoundedEventsQa.java"
  java -cp "$base/work/host-test" com.shomer.kolh2.nativeui.BoundedEventsQa | tee "$proof/host.txt"
  python3 "$src/upgrade-diagnostic.py" "$base/work/prior.apk" "$base/work/apktool.jar" "$base/work/ecj.jar" "$platform" "$bt" "$base/work/diagnostic.apk" | tee -a "$proof/baseline.txt"
fi
unset GH_TOKEN
cp "$base/work/diagnostic.apk" "$proof/kolh2-0.0.3-unsigned-candidate.apk"
(cd "$proof"; sha256sum kolh2-0.0.3-unsigned-candidate.apk > candidate.sha256)
mkdir "$base/work/qa-classes" "$base/work/qa-dex"
javac -source 8 -target 8 -cp "$platform" -d "$base/work/qa-classes" "$src/qa/Journey.java"
jar cf "$base/work/qa.jar" -C "$base/work/qa-classes" .
"$bt/d8" --min-api 29 --lib "$platform" --output "$base/work/qa-dex" "$base/work/qa.jar"
"$bt/aapt" package -f -M "$src/qa/AndroidManifest.xml" -I "$platform" -F "$base/work/qa-unsigned.apk"
(cd "$base/work/qa-dex"; zip -q "$base/work/qa-unsigned.apk" classes.dex)
"$bt/aapt" dump badging "$base/work/prior.apk" | grep -F "versionCode='2' versionName='0.0.2'"
"$bt/aapt" dump badging "$base/work/diagnostic.apk" | grep -F "versionCode='3' versionName='0.0.3'"
diff -u <("$bt/aapt" dump permissions "$base/work/prior.apk"|sort) <("$bt/aapt" dump permissions "$base/work/diagnostic.apk"|sort)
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
disk.dataPartition.size=4096M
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
# Sign only local disposable packaging variants, never the original splits.
keytool -genkeypair -alias offline -keystore "$base/local-test.jks" -storepass disposable123 -keypass disposable123 -dname 'CN=Disposable Kol v2 QA' -keyalg RSA -keysize 2048 -validity 2 -storetype PKCS12 >/dev/null
chmod 600 "$base/local-test.jks"
for f in prior diagnostic qa-unsigned; do
 "$bt/zipalign" -f 4 "$base/work/$f.apk" "$base/$f-aligned.apk"
 "$bt/apksigner" sign --ks "$base/local-test.jks" --ks-pass pass:disposable123 --ks-key-alias offline --out "$base/$f-test.apk" "$base/$f-aligned.apk"
 "$bt/apksigner" verify "$base/$f-test.apk"
done
"$ADB" shell wm density 120
if [[ "${MODERN_WEBVIEW:-1}" == 1 ]]; then
  cd "$base/work"
  GIT_LFS_SKIP_SMUDGE=1 git clone --no-tags --filter=blob:none https://github.com/Shomer-TCL/shomer-webview webview-patches
  git -C webview-patches checkout --detach 2ab29776279c3cdd36311ffeec7a6ecdc6326a2f
  test "$(git -C webview-patches rev-parse HEAD)" = 2ab29776279c3cdd36311ffeec7a6ecdc6326a2f
  if ! printf '%s  %s\n' c66024c85de04313e96a9d79dda3f07b2f5251dc6329fcc0949369d5f1c80c85 "$public_cache/webview159-x86.apk" | sha256sum -c --status; then
  GIT_LFS_SKIP_SMUDGE=1 git clone --no-tags --filter=blob:none https://github.com/LineageOS/android_external_chromium-webview_prebuilt_x86_64 webview-x86
  git -C webview-x86 checkout --detach 196df0260cd2d7ecdd94926c010202dc6162d391
  test "$(git -C webview-x86 rev-parse HEAD)" = 196df0260cd2d7ecdd94926c010202dc6162d391
  git -C webview-x86 lfs install --local --skip-smudge
  git -C webview-x86 lfs pull --include webview.apk
  printf '%s  %s\n' c66024c85de04313e96a9d79dda3f07b2f5251dc6329fcc0949369d5f1c80c85 webview-x86/webview.apk | sha256sum -c
    cp webview-x86/webview.apk "$public_cache/webview159-x86.apk.partial"
    mv "$public_cache/webview159-x86.apk.partial" "$public_cache/webview159-x86.apk"
  else
    mkdir -p webview-x86
    cp "$public_cache/webview159-x86.apk" webview-x86/webview.apk
  fi
  printf '%s  %s\n' c66024c85de04313e96a9d79dda3f07b2f5251dc6329fcc0949369d5f1c80c85 webview-x86/webview.apk | sha256sum -c
  python3 webview-patches/prepare.py x86_64 webview-x86/webview.apk webview-unsigned.apk | tee -a "$proof/baseline.txt"
  "$bt/zipalign" -P 16 -f 4 webview-unsigned.apk webview-aligned.apk
  path=$("$ADB" shell pm path com.android.webview | tr -d '\r'|sed -n 's/^package://p'|head -1)
  [[ "$path" == /system/* || "$path" == /product/* ]]
  "$ADB" pull "$path" stock-emulator.apk >/dev/null
  stock_cert=$("$bt/apksigner" verify --print-certs stock-emulator.apk | sed -n 's/.*certificate SHA-256 digest: //p' | head -1)
  [[ "$stock_cert" =~ ^[a-f0-9]{64}$ ]]
  match=
  for name in testkey platform; do
    for ext in x509.pem pk8; do
      curl -fsSL --retry 2 --max-time 60 "https://android.googlesource.com/platform/build/+/refs/tags/android-11.0.0_r48/target/product/security/$name.$ext?format=TEXT" | base64 -d > "$name.$ext"
    done
    actual=$(openssl x509 -in "$name.x509.pem" -outform DER | sha256sum | cut -d' ' -f1)
    if [[ "$actual" == "$stock_cert" ]]; then match=$name; break; fi
  done
  touch "$public_cache/.verified-complete"
  test -n "$match"
  "$bt/apksigner" sign --key "$match.pk8" --cert "$match.x509.pem" --out webview-test.apk webview-aligned.apk
  "$bt/apksigner" verify --print-certs webview-test.apk | grep -F "$stock_cert"
  fence
  "$ADB" install -r webview-test.apk
  for ((try=0;try<30;try++)); do
    "$ADB" shell dumpsys webviewupdate | grep -E 'Current WebView package.*159\.0\.8154\.80' && break
    sleep 2
  done
  "$ADB" shell dumpsys webviewupdate | grep -E 'Current WebView package.*159\.0\.8154\.80' | tee -a "$proof/baseline.txt"
fi
fence
"$ADB" install "$base/prior-test.apk"
"$ADB" install "$base/qa-unsigned-test.apk"
"$ADB" shell dumpsys package com.shomer.kolh2 | grep -F 'versionCode=2 '
uid_before=$("$ADB" shell stat -c %u /data/data/com.shomer.kolh2 | tr -d '\r')
timeout 120s "$ADB" shell am instrument -w -r -e phase prior com.shomer.kolh2.qa/com.shomer.kolh2.qa.Journey | tee "$proof/prior.txt"
grep -E 'PASS prior release [0-9]+ checks' "$proof/prior.txt"
grep -F 'INSTRUMENTATION_CODE: -1' "$proof/prior.txt"
fence
"$ADB" install -r "$base/diagnostic-test.apk"
"$ADB" shell dumpsys package com.shomer.kolh2 | grep -F 'versionCode=3 '
uid=$("$ADB" shell stat -c %u /data/data/com.shomer.kolh2 | tr -d '\r')
test "$uid" = "$uid_before"
echo 'PASS ordinary same-disposable-certificate upgrade 0.0.2 to 0.0.3 retained application UID' | tee -a "$proof/baseline.txt"
# Offline synthetic video (silence/plain color) and two-page vector PDF.
ffmpeg -nostdin -loglevel error -f lavfi -i color=c=0x173455:s=240x180:r=15 -f lavfi -i anullsrc=r=44100:cl=mono -t 30 -c:v libx264 -profile:v baseline -g 15 -pix_fmt yuv420p -c:a aac -b:a 48k -movflags +faststart "$base/qa-video.mp4"
python3 - "$base/qa-pages.pdf" <<'PYPDF'
import sys
from pathlib import Path
objs=[b'<< /Type /Catalog /Pages 2 0 R >>',b'<< /Type /Pages /Kids [3 0 R 4 0 R] /Count 2 >>',b'<< /Type /Page /Parent 2 0 R /MediaBox [0 0 240 180] /Contents 5 0 R >>',b'<< /Type /Page /Parent 2 0 R /MediaBox [0 0 240 180] /Contents 6 0 R >>']
for color in ('0.1 0.3 0.5','0.5 0.2 0.1'):
 data=f'{color} rg 10 10 220 160 re f'.encode()
 objs.append(b'<< /Length '+str(len(data)).encode()+b' >>\nstream\n'+data+b'\nendstream')
out=bytearray(b'%PDF-1.4\n');offs=[0]
for i,obj in enumerate(objs,1):
 offs.append(len(out));out.extend(f'{i} 0 obj\n'.encode()+obj+b'\nendobj\n')
x=len(out);out.extend(f'xref\n0 {len(offs)}\n0000000000 65535 f \n'.encode())
for o in offs[1:]:out.extend(f'{o:010d} 00000 n \n'.encode())
out.extend(f'trailer\n<< /Size {len(offs)} /Root 1 0 R >>\nstartxref\n{x}\n%%EOF\n'.encode());Path(sys.argv[1]).write_bytes(out)
PYPDF
"$ADB" push "$base/qa-video.mp4" /data/local/tmp/qa-video.mp4
"$ADB" push "$base/qa-pages.pdf" /data/local/tmp/qa-pages.pdf
uid=$("$ADB" shell stat -c %u /data/data/com.shomer.kolh2 | tr -d '\r')
"$ADB" shell "mkdir -p /data/data/com.shomer.kolh2/files; cp /data/local/tmp/qa-video.mp4 /data/local/tmp/qa-pages.pdf /data/data/com.shomer.kolh2/files/; chown -R $uid:$uid /data/data/com.shomer.kolh2/files; restorecon -R /data/data/com.shomer.kolh2/files"
fence
# Separate independently reported test groups, sharing the one fenced emulator.
# Force-stop between groups so neither relies on Activity state from the other.
failed=0
for phase in navigation regression; do
  "$ADB" shell am force-stop com.shomer.kolh2
  if timeout 240s "$ADB" shell am instrument -w -r -e phase "$phase" com.shomer.kolh2.qa/com.shomer.kolh2.qa.Journey | tee "$proof/$phase.txt" &&
     grep -E 'PASS [0-9]+ Android offline diagnostic checks' "$proof/$phase.txt" &&
     grep -F 'INSTRUMENTATION_CODE: -1' "$proof/$phase.txt"; then
    echo "PASS group $phase"
  else
    failed=1
    "$ADB" pull /data/data/com.shomer.kolh2/files/qa-failure.png "$proof/qa-failure-$phase.png" || true
  fi
done
cat "$proof/navigation.txt" "$proof/regression.txt" > "$proof/diagnostic.txt"
[[ "$failed" == 0 ]]
fence
sha256sum "$base/work/diagnostic.apk" | tee -a "$proof/baseline.txt"
mv "$proof/kolh2-0.0.3-unsigned-candidate.apk" "$proof/kolh2-0.0.3-unsigned-tested.apk"
(cd "$proof"; sha256sum kolh2-0.0.3-unsigned-tested.apk > candidate.sha256)
for pic in home-light home-dark native-options-selection native-page-controls drawer-scroll route-results settings-dark player-dark pdf-dark; do
 "$ADB" pull "/data/data/com.shomer.kolh2/files/qa-$pic.png" "$proof/qa-$pic.png"
done
sha256sum "$base/work/prior.apk" >> "$proof/baseline.txt"
cat "$proof/baseline.txt"

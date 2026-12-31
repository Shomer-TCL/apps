#!/usr/bin/env bash
# Manual-only Kol v2 packaging QA. Input supplied from authorized restricted private storage. Export text proof only.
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
test -f "${INPUT_XAPK:?private upstream input file required}"
cp -- "$INPUT_XAPK" "$base/work/upstream.xapk"
printf '%s  %s\n' a592521b89bac7408f2fa7b8bf6a7c11a30ba35538b6e5b6bc4a8531ede891dd "$base/work/upstream.xapk" | sha256sum -c
unset INPUT_XAPK GH_TOKEN
curl -fsSL --retry 2 --max-time 120 https://github.com/REAndroid/APKEditor/releases/download/V1.4.9/APKEditor-1.4.9.jar -o "$base/work/APKEditor.jar"
curl -fsSL --retry 2 --max-time 120 https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar -o "$base/work/apktool.jar"
python3 "$src/verify-merge.py" "$base/work/upstream.xapk" "$base/work/APKEditor.jar" "$bt" "$base/work/merged.apk"
python3 "$src/package-baseline.py" "$base/work/merged.apk" "$base/work/renamed.apk"
python3 "$src/remove-google-signin.py" "$base/work/renamed.apk" "$base/work/apktool.jar" "$base/work/no-google.apk"
mkdir "$base/work/splits"
unzip -q "$base/work/upstream.xapk" '*.apk' -d "$base/work/splits"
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
# Sign only local disposable packaging variants, never the original splits.
keytool -genkeypair -alias offline -keystore "$base/local-test.jks" -storepass disposable123 -keypass disposable123 -dname 'CN=Disposable Kol v2 QA' -keyalg RSA -keysize 2048 -validity 2 -storetype PKCS12 >/dev/null
chmod 600 "$base/local-test.jks"
for f in merged renamed no-google; do
 "$bt/zipalign" -f 4 "$base/work/$f.apk" "$base/$f-aligned.apk"
 "$bt/apksigner" sign --ks "$base/local-test.jks" --ks-pass pass:disposable123 --ks-key-alias offline --out "$base/$f-test.apk" "$base/$f-aligned.apk"
 "$bt/apksigner" verify "$base/$f-test.apk"
done
"$ADB" shell wm density 120
proof="$RUNNER_TEMP/kol-v2-proof"; mkdir -p "$proof"
echo "source_commit=$(git rev-parse HEAD)" > "$proof/baseline.txt"
launch() {
 local pkg="$1" class="$2"
 shift 2
 fence
 "$ADB" shell am force-stop "$pkg"
 "$ADB" shell am start -W -n "$pkg/com.khl.www2.$class" "$@" | tee "$base/launch.txt"
 grep -F 'Status: ok' "$base/launch.txt"
 sleep 4
 # The original intentionally launches a custom tab if the installed WebView
 # has a positive major version below 100. Preserve/verify this parity.
 local current
 current=$("$ADB" shell dumpsys activity activities | grep -E 'mResumedActivity|topResumedActivity' | head -4)
 if [[ "$class" == MainActivity ]] && grep -Fq 'org.chromium.webview_shell' <<<"$current"; then
   "$ADB" shell dumpsys webviewupdate | grep -E 'Current WebView package.*[ ,(][1-9][0-9]?\.' | tee -a "$proof/baseline.txt"
   echo "PASS: $pkg original old-WebView external fallback (offline)" >> "$proof/baseline.txt"
 else
   grep -Eq "$pkg/(com.khl.www2.)?$class|$pkg/\.$class" <<<"$current"
   "$ADB" shell pidof "$pkg" >/dev/null
   echo "PASS: $pkg/$class launch" >> "$proof/baseline.txt"
 fi
}
# Start from original, compare original and merged packages on same guest without sharing app state.
fence
"$ADB" install-multiple "$base/work/splits/com.khl.www2.apk" "$base/work/splits/config.en.apk" "$base/work/splits/config.fr.apk" "$base/work/splits/config.xxhdpi.apk"
test "$("$ADB" shell pm path com.khl.www2 | grep -c '^package:')" = 4
launch com.khl.www2 MainActivity
launch com.khl.www2 PrefsActivity
"$ADB" uninstall com.khl.www2
"$ADB" install "$base/merged-test.apk"
test "$("$ADB" shell pm path com.khl.www2 | grep -c '^package:')" = 1
launch com.khl.www2 MainActivity
launch com.khl.www2 PrefsActivity
# Keep merged upstream installed and install renamed package beside it.
"$ADB" install "$base/renamed-test.apk"
test "$("$ADB" shell pm path com.shomer.kolh2 | grep -c '^package:')" = 1
launch com.shomer.kolh2 MainActivity
launch com.shomer.kolh2 PrefsActivity
"$ADB" shell pm path com.khl.www2 | grep -F package:
# Update same package with no-Google candidate; preserve installation identity.
uid_before=$("$ADB" shell stat -c %u /data/data/com.shomer.kolh2 | tr -d '\r')
"$ADB" shell 'mkdir -p /data/data/com.shomer.kolh2/files; echo qa-sentinel > /data/data/com.shomer.kolh2/files/qa-sentinel'
"$ADB" install -r "$base/no-google-test.apk"
test "$uid_before" = "$("$ADB" shell stat -c %u /data/data/com.shomer.kolh2 | tr -d '\r')"
"$ADB" shell cat /data/data/com.shomer.kolh2/files/qa-sentinel | grep -Fx qa-sentinel
launch com.shomer.kolh2 MainActivity
launch com.shomer.kolh2 PrefsActivity
fence
echo 'PASS: offline launch, merge, rename, coexistence and no-Google in-place update; actual provider web behavior NOT tested' >> "$proof/baseline.txt"
sha256sum "$base/work/merged.apk" "$base/work/renamed.apk" "$base/work/no-google.apk" >> "$proof/baseline.txt"
cat "$proof/baseline.txt"

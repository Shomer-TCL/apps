#!/usr/bin/env bash
# Manual-only offline QA. Export only the verified unsigned APK and proof.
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
[[ "${INPUT_ASSET_ID:-}" =~ ^[0-9]+$ ]]
test -n "$GH_TOKEN"
gh api -H 'Accept: application/octet-stream' "repos/$GITHUB_REPOSITORY/releases/assets/$INPUT_ASSET_ID" > "$base/work/original.apk"
unset GH_TOKEN
test "$(stat -c %s "$base/work/original.apk")" = 6407803
printf '%s  %s\n' 6acf66f5a27e2e5298b95694ba87676b12be8dd3a888e132d449d7217cfa6305 "$base/work/original.apk" | sha256sum -c
curl -fsSL --retry 2 --max-time 120 https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar -o "$base/work/apktool.jar"
printf '%s  %s\n' dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423 "$base/work/apktool.jar" | sha256sum -c
bash "$src/build.sh" "$base/work" "$bt"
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
"$ADB" root
sleep 3
timeout 60s "$ADB" wait-for-device
"$ADB" shell 'test "$(id -u)" = 0'
"$ADB" shell 'svc wifi disable; svc data disable; cmd connectivity airplane-mode enable' || true
# Fail closed: guest cannot reach any non-loopback service, including both IP
# versions. No lecture is selected and no playback is activated in the UI test.
"$ADB" shell 'iptables -I OUTPUT 1 ! -o lo -j REJECT && ip6tables -I OUTPUT 1 ! -o lo -j REJECT'
fence() { "$ADB" shell 'iptables -C OUTPUT ! -o lo -j REJECT && ip6tables -C OUTPUT ! -o lo -j REJECT'; }
fence
echo 'PASS: guest external IPv4/IPv6 egress denied before APK install.'
"$ADB" shell input keyevent KEYCODE_WAKEUP
"$ADB" shell wm dismiss-keyguard
"$ADB" shell wm size 240x320
for setting in window_animation_scale transition_animation_scale animator_duration_scale; do
 "$ADB" shell settings put global "$setting" 0
done
# Ephemeral per-run key; never export this key or the disposable signed APK.
keytool -genkeypair -alias offline -keystore "$base/local-test.jks" -storepass disposable123 -keypass disposable123 -dname 'CN=Disposable Offline UI Test' -keyalg RSA -keysize 2048 -validity 2 -storetype PKCS12 >/dev/null
chmod 600 "$base/local-test.jks"
"$bt/zipalign" -f 4 "$base/work/candidate-unsigned.apk" "$base/aligned.apk"
"$bt/apksigner" sign --ks "$base/local-test.jks" --ks-pass pass:disposable123 --ks-key-alias offline --out "$base/test.apk" --min-sdk-version 9 "$base/aligned.apk"
"$bt/apksigner" verify "$base/test.apk"
"$bt/zipalign" -c 4 "$base/aligned.apk"
sha256sum "$base/work/candidate-unsigned.apk" "$base/aligned.apk" "$base/test.apk" > "$base/before-test.sha256"
fence
"$ADB" install -g "$base/test.apk"
"$ADB" shell wm density 120
fence
"$ADB" shell am start -W -n com.shomer.kolh/com.khl.kiosk.MainMenu | tee "$base/launch.txt"
grep -F 'Status: ok' "$base/launch.txt"
# Permit offline initialization/copy of the supplied catalog without playing content.
for ((try=0;try<30;try++)); do
 line=$("$ADB" shell dumpsys activity activities | grep -E 'mResumedActivity:.*com.shomer.kolh/' || true)
 if [[ -n "$line" ]]; then break; fi
 sleep 2
done
[[ -n "$line" ]]
sleep 8
"$ADB" shell dumpsys activity activities | grep -E 'mResumedActivity:.*com.shomer.kolh/' >/dev/null
"$ADB" shell pm path com.shomer.kolh | grep -q '^package:'
"$ADB" shell 'test -d /data/user/0/com.shomer.kolh && test ! -d /data/user/0/com.android.cts.khl.kiosk && test ! -d /data/user/0/com.khl.kiosk'
if "$ADB" logcat -b crash -d -s AndroidRuntime:E | grep -F 'Process: com.shomer.kolh'; then
 echo 'App crash in offline launch' >&2; exit 1
fi
echo 'PASS: renamed package installed and launched on isolated Android 11 240x320; no content selected.'
fence
"$ADB" shell am force-stop com.shomer.kolh
sha256sum -c "$base/before-test.sha256"
python3 "$src/release-proof.py" "$base/aligned.apk" "$base/test.apk" "$bt" "$RUNNER_TEMP/kol-proof"

#!/usr/bin/env bash
# Manual-only offline QA. Export only the verified unsigned APK and proof.
set -euo pipefail
src="$(cd -- "$(dirname -- "$0")" && pwd)"
test -n "$RUNNER_TEMP"
base="$(mktemp -d "$RUNNER_TEMP/shomer-jstream-XXXXXX")"
chmod 700 "$base"
emulator_pid=
cleanup() {
 status=$?
 trap - EXIT
 if [[ $status != 0 ]]; then
   tail -n 30 "$base/emulator.log" >&2 2>/dev/null || true
   # Isolated emulator contains only synthetic station rows; capture only JVM/
   # Android runtime fatal diagnostics, not full system/app logs or screenshots.
   if [[ -n "$emulator_pid" && -x "$base/sdk/platform-tools/adb" ]]; then
     echo 'Failure diagnostic: AndroidRuntime error log (isolated synthetic guest)' >&2
     timeout 15s "$base/sdk/platform-tools/adb" -s emulator-5560 logcat -b crash -d -s AndroidRuntime:E 2>/dev/null | tail -n 100 >&2 || true
   fi
 fi
 if [[ -n "$emulator_pid" ]]; then kill "$emulator_pid" 2>/dev/null || true; wait "$emulator_pid" 2>/dev/null || true; fi
 if [[ -x "$base/sdk/platform-tools/adb" ]]; then "$base/sdk/platform-tools/adb" kill-server >/dev/null 2>&1 || true; fi
 # Build files and ephemeral private signing material remain in a fresh runner temp dir.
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
# versions. No actual station is selected or playback activated in the UI test.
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
"$bt/apksigner" sign --ks "$base/local-test.jks" --ks-pass pass:disposable123 --ks-key-alias offline --out "$base/test.apk" "$base/aligned.apk"
"$bt/apksigner" verify "$base/test.apk"
"$bt/zipalign" -c 4 "$base/aligned.apk"
sha256sum "$base/work/candidate-unsigned.apk" "$base/aligned.apk" "$base/test.apk" > "$base/before-test.sha256"
fence
"$ADB" install "$base/test.apk"
fence
bash "$src/transport-test.sh" "$bt" "$base"
fence
bash "$src/catalog-test.sh" "$bt" "$base"
fence
python3 "$src/retirement-test.py" "$base"
fence
for density in 120 160; do
 "$ADB" shell am force-stop com.shomer.jstream
 "$ADB" shell pm clear com.shomer.jstream
 "$ADB" shell wm density "$density"
 fence
 # Seed the app's exact version-4 SQLite schema with only synthetic, closed
 # loopback destinations. Do not rely on a vendor station catalog at runtime.
 python3 "$src/fixture-db.py" create "$base/synthetic-$density.db"
 "$ADB" push "$base/synthetic-$density.db" /data/local/tmp/jstream-synthetic.db
 "$ADB" shell 'set -e; d=/data/user/0/com.shomer.jstream; test -d "$d"; u=$(stat -c %u "$d"); g=$(stat -c %g "$d"); test "$u" -ge 10000; mkdir -p "$d/databases"; chown "$u:$g" "$d/databases"; chmod 700 "$d/databases"; cp /data/local/tmp/jstream-synthetic.db "$d/databases/stations.db"; chown "$u:$g" "$d/databases/stations.db"; chmod 600 "$d/databases/stations.db"; restorecon -RF "$d/databases"; rm /data/local/tmp/jstream-synthetic.db'
 fence
 "$ADB" shell am start -W -n com.shomer.jstream/com.brochos.jstream.activity.HomeActivity
 echo "Testing physical-direction navigation at 240x320 density $density"
 python3 "$src/keypad-test.py"
 fence
 "$ADB" shell am force-stop com.shomer.jstream
 "$ADB" pull /data/user/0/com.shomer.jstream/databases/stations.db "$base/after-$density.db"
 python3 "$src/fixture-db.py" verify "$base/after-$density.db"
 if [[ "$density" == 120 ]]; then
   fence
   python3 "$src/playback-test.py" "$bt" "$base"
   fence
 fi
done
echo 'PASS: two offline Android 11 keypad layouts, native softkeys and synthetic-only station selections; no actual station activation.'
fence

# This gate executes only after both UI runs, fixture checks, and fences succeed.
sha256sum -c "$base/before-test.sha256"
fence
python3 "$src/release-proof.py" create "$base/work/candidate-unsigned.apk" "$base/aligned.apk" "$base/test.apk" "$bt" "$RUNNER_TEMP/jstream-proof"

#!/usr/bin/env bash
# Execute the exact APK's Java/DEX transport classes using synthetic loopback only.
set -euo pipefail
src="$(cd -- "$(dirname -- "$0")" && pwd)"
test "$#" = 2
bt="$1"
work="$2"
mkdir -p "$work/transport-classes"
javac --release 8 -d "$work/transport-classes" "$src/TransportSmoke.java"
jar cf "$work/transport-classes.jar" -C "$work/transport-classes" .
"$bt/d8" --min-api 21 --output "$work/transport-test.zip" "$work/transport-classes.jar"
apk="$("$ADB" shell pm path com.shomer.jstream | tr -d '\r' | sed -n 's/^package://p' | head -1)"
[[ "$apk" = /data/app/*/base.apk ]]
"$ADB" push "$work/transport-test.zip" /data/local/tmp/shomer-transport-test.zip
timeout 35s "$ADB" shell "CLASSPATH=/data/local/tmp/shomer-transport-test.zip:$apk app_process /system/bin com.shomer.test.TransportSmoke"
"$ADB" shell rm -f /data/local/tmp/shomer-transport-test.zip

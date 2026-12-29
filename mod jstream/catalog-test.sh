#!/usr/bin/env bash
# Execute actual APK SQLite migration and station URL resolution with local data.
set -euo pipefail
src="$(cd -- "$(dirname -- "$0")" && pwd)"
test "$#" = 2
bt="$1"
work="$2"
mkdir -p "$work/catalog-classes"
javac --release 8 -d "$work/catalog-classes" "$src/CatalogSmoke.java"
jar cf "$work/catalog-classes.jar" -C "$work/catalog-classes" .
"$bt/d8" --min-api 21 --output "$work/catalog-test.zip" "$work/catalog-classes.jar"
apk="$("$ADB" shell pm path com.shomer.jstream | tr -d '\r' | sed -n 's/^package://p' | head -1)"
[[ "$apk" = /data/app/*/base.apk ]]
"$ADB" push "$work/catalog-test.zip" /data/local/tmp/shomer-catalog-test.zip
db=/data/local/tmp/shomer-catalog-test.db
"$ADB" shell "rm -f $db $db-journal $db-wal $db-shm"
legacy=''
if "$ADB" shell 'test -f /system/framework/org.apache.http.legacy.jar'; then
 legacy=:/system/framework/org.apache.http.legacy.jar
fi
timeout 35s "$ADB" shell "CLASSPATH=/data/local/tmp/shomer-catalog-test.zip:$apk$legacy app_process /system/bin com.shomer.test.CatalogSmoke $db"
"$ADB" shell "rm -f /data/local/tmp/shomer-catalog-test.zip $db $db-journal $db-wal $db-shm"

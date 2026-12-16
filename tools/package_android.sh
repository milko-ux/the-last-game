#!/bin/bash
# The Google Play build: a signed release AAB from preset "Android (Play)".
#
#   tools/package_android.sh
#
# Writes ../the-last-game-build/android/TheLastGame.aab, signed with the UPLOAD key
# in ~/.thelastgame/android/ (never in the repo: the password goes to Godot through
# its environment variables, so export_presets.cfg never holds it).
# Godot runs headless with a kill switch (no `timeout` on this Mac). The first run
# downloads Gradle and its libraries (a few minutes); later runs take ~1-2 min.
#
# Before EVERY upload to Play: raise version/code in export_presets.cfg's
# [preset.3.options] (Play refuses a code it has seen) and bump
# application/config/version in project.godot (the version name players see).
set -u
cd "$(dirname "$0")/.."

GODOT=/Users/benim/Downloads/Godot.app/Contents/MacOS/Godot
KEYDIR="$HOME/.thelastgame/android"
OUT=../the-last-game-build/android/TheLastGame.aab
LOG=../the-last-game-build/android/package_android.log
LIMIT=1200   # seconds before the kill switch fires

[ -f "$KEYDIR/upload.keystore" ] || { echo "No upload key at $KEYDIR/upload.keystore"; exit 1; }
mkdir -p ../the-last-game-build/android
export JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home
export GODOT_ANDROID_KEYSTORE_RELEASE_PATH="$KEYDIR/upload.keystore"
export GODOT_ANDROID_KEYSTORE_RELEASE_USER=upload
GODOT_ANDROID_KEYSTORE_RELEASE_PASSWORD="$(cat "$KEYDIR/upload_keystore_password.txt")"
export GODOT_ANDROID_KEYSTORE_RELEASE_PASSWORD

# The Gradle project Godot builds from lives in android/build (git-ignored: it is
# Godot's template, unpacked). Install it the first time, or after a Godot update.
TEMPLATE=()
if [ ! -f android/build/build.gradle ] || [ "$(cat android/.build_version 2>/dev/null)" != "4.7.1.stable" ]; then
	rm -rf android/build
	TEMPLATE=(--install-android-build-template)
fi

rm -f "$OUT"
echo "Exporting $OUT (log: $LOG) ..."
"$GODOT" --headless --path . ${TEMPLATE[@]+"${TEMPLATE[@]}"} --export-release "Android (Play)" "$OUT" >"$LOG" 2>&1 &
PID=$!
for ((i = 0; i < LIMIT; i++)); do
	kill -0 $PID 2>/dev/null || break
	sleep 1
done
if kill -0 $PID 2>/dev/null; then
	kill $PID; echo "KILLED after ${LIMIT}s - see $LOG"; exit 1
fi
wait $PID; CODE=$?

if [ $CODE -ne 0 ] || [ ! -s "$OUT" ]; then
	echo "EXPORT FAILED (exit $CODE) - last lines of $LOG:"; tail -25 "$LOG"; exit 1
fi
# Proof it is signed with the upload key (not Godot's debug key).
if ! "$JAVA_HOME/bin/jarsigner" -verify -verbose -certs "$OUT" 2>/dev/null | grep -q "CN=The Last Game"; then
	echo "AAB NOT SIGNED with the upload key"; exit 1
fi
echo "OK: $OUT ($(du -h "$OUT" | cut -f1)), signed with the upload key"
grep -E '^version/code=' export_presets.cfg | tail -1

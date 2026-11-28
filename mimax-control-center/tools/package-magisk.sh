#!/usr/bin/env bash
set -euo pipefail

APK="${1:-}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$HERE/out"
MOD="$OUT/Mi_Max_Control_Center"

if [[ -z "$APK" || ! -f "$APK" ]]; then
  echo "Usage: $0 /absolute/path/to/built/SystemUI.apk" >&2
  exit 2
fi

if ! command -v zip >/dev/null 2>&1; then
  echo "zip is required." >&2
  exit 2
fi

if command -v aapt >/dev/null 2>&1; then
  if ! aapt dump badging "$APK" 2>/dev/null | grep -q "package: name=\x27com.android.systemui\x27"; then
    echo "The supplied APK is not package com.android.systemui." >&2
    exit 3
  fi
else
  echo "Warning: aapt unavailable; package-name validation skipped." >&2
fi

rm -rf "$MOD"
mkdir -p "$MOD/system/priv-app/SystemUI"
cp "$APK" "$MOD/system/priv-app/SystemUI/SystemUI.apk"
cp "$HERE/module/module.prop" "$MOD/module.prop"
cp "$HERE/module/customize.sh" "$MOD/customize.sh"
cp "$HERE/module/uninstall.sh" "$MOD/uninstall.sh"
mkdir -p "$MOD/META-INF/com/google/android"
cp "$HERE/module/update-binary" "$MOD/META-INF/com/google/android/update-binary"
cp "$HERE/module/updater-script" "$MOD/META-INF/com/google/android/updater-script"
chmod 0755 "$MOD/customize.sh" "$MOD/uninstall.sh" "$MOD/META-INF/com/google/android/update-binary"

(
  cd "$MOD"
  zip -qr "$OUT/Mi_Max_Control_Center-AOSP-7.1.2.zip" .
)
echo "Created: $OUT/Mi_Max_Control_Center-AOSP-7.1.2.zip"
echo "Install only in the matching AOSP 7.1.2 virtual guest."

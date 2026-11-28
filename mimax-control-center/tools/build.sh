#!/usr/bin/env bash
set -euo pipefail

AOSP_ROOT="${1:-${ANDROID_BUILD_TOP:-}}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
if [[ -z "$AOSP_ROOT" || ! -f "$AOSP_ROOT/build/envsetup.sh" ]]; then
  echo "Usage: $0 /path/to/complete/aosp-7.1.2/tree [lunch-target]" >&2
  exit 2
fi

TARGET="${2:-aosp_arm-userdebug}"
bash "$HERE/tools/apply.sh" "$AOSP_ROOT"

cd "$AOSP_ROOT"
# shellcheck disable=SC1091
source build/envsetup.sh
lunch "$TARGET"
mmm packages/SystemUI

APK="$(find "$AOSP_ROOT/out/target/product" -path '*/system/priv-app/SystemUI/SystemUI.apk' -type f -print -quit)"
if [[ -z "$APK" ]]; then
  APK="$(find "$AOSP_ROOT/out/target/common/obj/APPS/SystemUI_intermediates" -name 'package.apk' -type f -print -quit)"
fi
if [[ -z "$APK" ]]; then
  echo "Build command completed, but the expected SystemUI APK was not found." >&2
  exit 4
fi

echo "Built SystemUI APK: $APK"
bash "$HERE/tools/package-magisk.sh" "$APK"

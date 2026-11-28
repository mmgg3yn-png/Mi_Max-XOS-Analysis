#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-${ANDROID_BUILD_TOP:-}}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
PATCH="$HERE/patches/0001-mimax-native-qs-layout.patch"

if [[ -z "$ROOT" ]]; then
  echo "Usage: $0 /path/to/aosp/source/tree" >&2
  exit 2
fi

# Accept either the AOSP root or frameworks/base itself.
if [[ -d "$ROOT/frameworks/base/packages/SystemUI" ]]; then
  BASE="$ROOT/frameworks/base"
elif [[ -d "$ROOT/packages/SystemUI" ]]; then
  BASE="$ROOT"
else
  echo "Could not find frameworks/base/packages/SystemUI in: $ROOT" >&2
  exit 2
fi

if [[ ! -f "$BASE/packages/SystemUI/src/com/android/systemui/qs/QSPanel.java" ]]; then
  echo "SystemUI QSPanel.java is missing." >&2
  exit 2
fi

TAG="$(git -C "$BASE" describe --tags --exact-match HEAD 2>/dev/null || true)"
if [[ "$TAG" != "android-7.1.2_r39" ]]; then
  echo "Expected frameworks/base tag android-7.1.2_r39; found: ${TAG:-unknown}" >&2
  echo "Refusing to patch a different Android baseline." >&2
  exit 3
fi

git -C "$BASE" apply --check "$PATCH"
git -C "$BASE" apply "$PATCH"
echo "Mi_Max Nougat QS source patch applied."

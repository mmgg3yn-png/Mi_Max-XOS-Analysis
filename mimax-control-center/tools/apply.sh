#!/usr/bin/env bash
set -euo pipefail

ROOT="${1:-${ANDROID_BUILD_TOP:-}}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
PATCH="$HERE/patches/0001-mimax-native-qs-layout.patch"

if [[ -z "$ROOT" || ! -d "$ROOT/packages/SystemUI" ]]; then
  echo "Usage: $0 /path/to/aosp/frameworks/base" >&2
  exit 2
fi

if [[ ! -f "$ROOT/packages/SystemUI/src/com/android/systemui/qs/QSPanel.java" ]]; then
  echo "This is not frameworks/base with the SystemUI source tree." >&2
  exit 2
fi

TAG="$(git -C "$ROOT" describe --tags --exact-match HEAD 2>/dev/null || true)"
if [[ "$TAG" != "android-7.1.2_r39" ]]; then
  echo "Expected frameworks/base tag android-7.1.2_r39; found: ${TAG:-unknown}" >&2
  echo "Refusing to patch a different Android baseline." >&2
  exit 3
fi

git -C "$ROOT" apply --check "$PATCH"
git -C "$ROOT" apply "$PATCH"
echo "Mi_Max Nougat QS source patch applied."

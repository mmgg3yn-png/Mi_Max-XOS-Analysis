# Mi_Max Control Center — AOSP 7.1.2

This branch starts the **native SystemUI port** for an AOSP Nougat 7.1.2 guest.
It does not install the Android 17 APK. It ports a small first-stage QS layout
change onto the matching Nougat framework source while keeping AOSP tile objects,
tile callbacks, listening lifecycle, brightness control, footer and detail panels.

## Exact baseline

- AOSP project: `platform/frameworks/base`
- Tag: `android-7.1.2_r39`
- Target module: `packages/SystemUI`
- Source files verified against that tag:
  - `qs/QSPanel.java` — blob `61812b6d2a26029764207a7625d7bb82ebfeccf0`
  - `statusbar/phone/QSTileHost.java` — blob `da698d8a95d4976425fa3fae6a81445870cab8ba`
  - `qs/QSTile.java` — blob `f743a4bf1a82588782eec47aefcd78ee325b47dd`
  - `qs/QSTileView.java` — blob `924779494bc129db5b3698d57a5236026cfec591`
  - `qs/TileLayout.java` — blob `a5a1eaaf6662caa1cf2a6fe0a6a00d57e02c8377`

## What this first port patch does

- Replaces the paged tile-layout implementation with a native Nougat
  `QSTileLayout` implementation named `MiMaxTileLayout`.
- Keeps the original `QSTile` instances and their callbacks; this is not a
  fake overlay and does not implement Wi-Fi/Bluetooth toggles itself.
- Uses a responsive two/three-column tile grid with a dark control-center
  surface and rounded/tinted tile backgrounds.
- Keeps QSPanel's original brightness view, footer, customization host and
  detail handling.

## Build

This is a source patch, not a ready-to-install APK. Build it inside a complete
AOSP 7.1.2 source tree on a supported Linux x86_64 build host. The phone/Termux
environment is not suitable for a full AOSP build.

```bash
# In a complete AOSP 7.1.2 tree:
git -C frameworks/base checkout android-7.1.2_r39
/path/to/this/repo/mimax-control-center/tools/apply.sh "$ANDROID_BUILD_TOP"
source build/envsetup.sh
lunch aosp_arm-userdebug
mmm packages/SystemUI
```

The exact product lunch target depends on the virtual ROM's architecture and
build configuration. Do not install an APK from a different Android baseline
or different framework build.

## Package

After a successful build, locate the freshly built SystemUI.apk under
`out/target/product/<product>/system/priv-app/SystemUI/SystemUI.apk` (or the
equivalent output path for the selected product), then run:

```bash
/path/to/this/repo/mimax-control-center/tools/package-magisk.sh /absolute/path/to/SystemUI.apk
```

The generated module is only suitable for the matching AOSP 7.1.2 guest and
must be tested there. The virtual environment's own **System Repair** action
is the recovery route you confirmed works.

## Status

- [x] Exact Android 7.1.2 source tag identified.
- [x] Nougat QS source files checked.
- [x] First native QS layout patch authored.
- [ ] Patch applied to a complete AOSP tree.
- [ ] SystemUI compiled.
- [ ] APK installed and tested in the virtual Android 7.1.2 environment.
- [ ] Magisk ZIP built from the tested APK.

No build or device test is claimed until those steps are completed.

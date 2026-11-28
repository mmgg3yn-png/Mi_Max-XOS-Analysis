#!/system/bin/sh

ui_print "*******************************"
ui_print " Mi_Max Control Center"
ui_print " AOSP Android 7.1.2 only"
ui_print "*******************************"

SDK="$(getprop ro.build.version.sdk)"
if [ "$SDK" != "25" ]; then
  abort "Unsupported Android SDK $SDK. This module requires Android 7.1.x (SDK 25)."
fi

APK="$MODPATH/system/priv-app/SystemUI/SystemUI.apk"
if [ ! -s "$APK" ]; then
  abort "SystemUI.apk is missing from the module."
fi

ui_print "- Android 7.1.x detected."
ui_print "- SystemUI replacement staged for systemless mount."
ui_print "- Use the virtual environment's System Repair feature if needed."

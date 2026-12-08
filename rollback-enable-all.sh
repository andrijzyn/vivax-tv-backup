#!/bin/bash
# Undo the 2026-12-08 cleanup: re-enable every disabled package, restore the Cultraview launcher,
# remove the HbbTV/factory-logger boot script and the Firefox/TV Bro user.js tweaks.
A="${1:-192.168.1.5:5555}"
adb connect "$A" >/dev/null
adb -s "$A" root >/dev/null; sleep 3; adb connect "$A" >/dev/null
grep -v '^#' "$(dirname "$0")/disabled-packages.txt" | grep . | while read p; do
  adb -s "$A" shell "pm enable $p" < /dev/null
done
adb -s "$A" shell 'cmd package set-home-activity cn.cultraview.launcher.technical.open/com.cultraview.launcher.technical.open.ui.MainActivity' < /dev/null
adb -s "$A" shell 'mount -o remount,rw / && rm -f /system/etc/init/debloat.rc /system/bin/debloat-late.sh; sync; mount -o remount,ro /' < /dev/null
adb -s "$A" shell 'rm -f /data/data/org.mozilla.firefox/files/mozilla/*/user.js /data/data/org.mozilla.firefox/files/mozilla/*/chrome/userContent.css /data/data/com.phlox.tvwebbrowser.gecko/files/mozilla/*/user.js /data/data/com.phlox.tvwebbrowser.gecko/files/mozilla/*/chrome/userContent.css' < /dev/null
echo "Done. Reboot the TV: adb -s $A reboot"

#!/system/bin/sh

apk=/system/etc/init/magisk/magisk.apk
installed=$(pm path com.topjohnwu.magisk | sed -n 's/^package://p' | head -n 1)
if [ -n "$installed" ] && cmp -s "$apk" "$installed"; then
    exit 0
fi

# Package Manager enforces the installed app's signature and retains its data
# on a compatible update. Log the response so a rejected update is visible in
# logcat while the original app and its data remain intact.
if response=$(pm install -r "$apk" 2>&1); then
    log -t MagiskWaydroid "Manager installed: $response"
else
    log -p e -t MagiskWaydroid "Manager install failed: $response"
    exit 1
fi

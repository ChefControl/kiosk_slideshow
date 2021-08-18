#!/bin/bash
#Script requires root permissions to run!
source config.sh
while true; do
if [ -e "$MEDIA_MOUNT_PATH" ]; then
/bin/mount "$DEV_PATH" "$MEDIA_MOUNT_PATH"
else
/bin/umount "$MEDIA_MOUNT_PATH"
fi
done

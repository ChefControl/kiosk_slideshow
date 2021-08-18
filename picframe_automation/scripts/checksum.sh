#!/bin/bash
#Script requires root permissions to run!
source config.sh
while true; do
	if [ -z "$(ls -A "$MEDIA_MOUNT_PATH")" ]; then
		echo "USB is Disconnected"
	else
		hash=$(find "$MEDIA_MOUNT_PATH" -maxdepth 1 -type f -printf '%s\n' | sort -n | sha1sum)
		echo "New Hash: $hash"
		old_hash=$(find "$PIC_PATH" -maxdepth 1 -type f -printf '%s\n' | sort -n | sha1sum)
		echo "Old Hash: $old_hash"
		if [[ "$hash" == "$old_hash" ]]; then
			echo "No Change Detected"
		else
			echo "Change detected. Purging"
			rm "$PIC_PATH"/* -f
      rm ../picframe_data/data/pictureframe.db3 -f
      cp "$MEDIA_MOUNT_PATH"/* "$PIC_PATH"/ 2>/dev/null
			systemctl restart picframe.service
		fi
	fi
sleep 5
done

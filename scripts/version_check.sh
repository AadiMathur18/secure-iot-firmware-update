#!/bin/bash

server_version=$(cat server/version.txt)
device_version=$(cat device/current_version.txt)

echo "Server Version: $server_version"
echo "Device Version: $device_version"

if [ "$server_version" -gt "$device_version" ]; then
    echo "New firmware available. Update allowed."
else
    echo "Rollback detected! Update blocked."
fi


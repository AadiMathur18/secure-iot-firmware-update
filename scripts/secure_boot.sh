#!/bin/bash

echo "Starting Secure Boot..."

openssl dgst -sha256 -verify keys/public_key.pem -signature device/firmware.sig device/firmware.bin

if [ $? -eq 0 ]; then
    echo "Firmware verified. Booting device..."
else
    echo "Firmware verification failed!"
    echo "Boot blocked for security."
fi


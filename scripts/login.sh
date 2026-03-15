#!/bin/bash

echo "Login Required"
read -p "Username: " user
read -s -p "Password: " pass
echo ""

if [[ "$user" == "admin" && "$pass" == "iot123" ]]; then
    echo "Access granted. Admin privileges."
elif [[ "$user" == "viewer" && "$pass" == "view123" ]]; then
    echo "Access granted. Read-only mode."
else
    echo "Access denied."
fi


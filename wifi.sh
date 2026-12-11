#!/bin/bash

echo "======================================"
echo "         WIFI PASSWORD VIEWER"
echo "======================================"

# Check whether nmcli is installed
if ! command -v nmcli &> /dev/null
then
    echo "Error: nmcli is not installed!"
    exit 1
fi

# Get saved WiFi connections
echo ""
echo "SAVED WIFI NETWORKS:"
echo "--------------------------------------"

nmcli -t -f NAME,TYPE connection show | grep ':802-11-wireless$' | cut -d: -f1

echo ""
echo "======================================"
echo "       WIFI PASSWORD DETAILS"
echo "======================================"

# Get WiFi connection names
connections=$(nmcli -t -f NAME,TYPE connection show | grep ':802-11-wireless$' | cut -d: -f1)

if [ -z "$connections" ]
then
    echo "No saved WiFi networks found!"
    exit 0
fi

# Display passwords
while IFS= read -r wifi
do
    echo ""
    echo "WiFi Name: $wifi"

    password=$(sudo nmcli --show-secrets -g 802-11-wireless-security.psk connection show "$wifi" 2>/dev/null)

    if [ -n "$password" ]
    then
        echo "Password: $password"
    else
        echo "Password: Not available (Open network or password not saved)"
    fi

    echo "--------------------------------------"

done <<< "$connections"

echo ""
echo "WiFi Password Viewer Completed!"

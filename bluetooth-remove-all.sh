#!/bin/bash
# Remove all paired Bluetooth devices (no sudo version)

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

echo -e "${GREEN}[*] Getting paired devices...${NC}"
devices=$(bluetoothctl paired-devices | awk '{print $2}')

if [ -z "$devices" ]; then
    echo -e "${RED}[-] No paired devices found.${NC}"
else
    for dev in $devices; do
        echo -e "${GREEN}[*] Disconnecting and removing device: $dev${NC}"
        bluetoothctl disconnect $dev
        bluetoothctl remove $dev
    done
fi

echo -e "${GREEN}[✓] Done. All paired devices removed.${NC}"


#!/bin/bash
# Auto-connect to a specific Bluetooth device (headphone)

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# CONFIGURATION: Set your headphone's MAC address or name here
HEADPHONE_MAC="00:00:00:00:00:00"  # Replace with your headphone's MAC address
HEADPHONE_NAME=""  # Or use the device name instead

# Function to get device MAC by name
get_device_mac() {
    local name="$1"
    bluetoothctl devices | grep "$name" | awk '{print $2}' | head -1
}

# Main logic
echo -e "${CYAN}🎧 Attempting to auto-connect to Bluetooth headphone...${NC}"

# If using device name, get the MAC address
if [ -n "$HEADPHONE_NAME" ] && [ "$HEADPHONE_MAC" == "00:00:00:00:00:00" ]; then
    echo -e "${BLUE}🔍 Looking up device MAC for: $HEADPHONE_NAME${NC}"
    HEADPHONE_MAC=$(get_device_mac "$HEADPHONE_NAME")
    
    if [ -z "$HEADPHONE_MAC" ]; then
        echo -e "${RED}❌ Device '$HEADPHONE_NAME' not found in paired devices.${NC}"
        echo -e "${YELLOW}📱 Available devices:${NC}"
        bluetoothctl devices
        exit 1
    fi
fi

# Validate MAC address format
if ! [[ "$HEADPHONE_MAC" =~ ^([0-9A-Fa-f]{2}:){5}([0-9A-Fa-f]{2})$ ]]; then
    echo -e "${RED}❌ Invalid MAC address: $HEADPHONE_MAC${NC}"
    echo -e "${YELLOW}📋 Available paired devices:${NC}"
    bluetoothctl paired-devices
    exit 1
fi

# Turn on Bluetooth
echo -e "${BLUE}📡 Turning on Bluetooth...${NC}"
bluetoothctl power on
sleep 1

# Start scanning for devices
echo -e "${BLUE}🔎 Scanning for Bluetooth devices (10 seconds)...${NC}"
bluetoothctl scan on &
SCAN_PID=$!
sleep 10
kill $SCAN_PID 2>/dev/null

# Trust the device
echo -e "${BLUE}🔐 Trusting device: $HEADPHONE_MAC${NC}"
bluetoothctl trust $HEADPHONE_MAC

# Connect to the device with retry logic
echo -e "${BLUE}🔗 Connecting to device: $HEADPHONE_MAC${NC}"
for attempt in 1 2 3; do
    echo -e "${YELLOW}⏳ Connection attempt $attempt/3...${NC}"
    bluetoothctl connect $HEADPHONE_MAC
    sleep 2
    
    if bluetoothctl info $HEADPHONE_MAC | grep -q "Connected: yes"; then
        echo -e "${GREEN}✅ Successfully connected to headphone!${NC}"
        break
    fi
done

# Final status check
echo -e "${CYAN}📊 Final status:${NC}"
bluetoothctl info $HEADPHONE_MAC | grep -E "Name|Connected|Alias"
echo -e "${GREEN}🎉 Done.${NC}"

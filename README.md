# Script Collection

A collection of utility scripts for common tasks.

## Scripts

### bluetooth-connect.sh
Bluetooth connection management script.

**Usage:**
```bash
./bluetooth-connect.sh
```

**Note:** You must add the Bluetooth device name and address in the script before using it.

**To get your Bluetooth device MAC address:**
```bash
bluetoothctl devices
```
This will list all paired devices with their MAC addresses in the format: `Device XX:XX:XX:XX:XX:XX DeviceName`

### bluetooth-remove-all.sh
Removes all paired Bluetooth devices.

**Usage:**
```bash
./bluetooth-remove-all.sh
```

### git-easy-push.sh
Simplified Git workflow for staging, committing, and pushing changes.

**Usage:**
```bash
./git-easy-push.sh
```

## Installation

Make scripts executable:
```bash
chmod +x *.sh
```

## Requirements

- Bash shell
- Appropriate system utilities (bluetoothctl for Bluetooth scripts, git for Git scripts)

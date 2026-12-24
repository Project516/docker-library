#!/bin/bash

set -e

# What ev3dev-base-files and ev3dev-bluez-config did on stretch.

read -r -d '' logo << 'EOF' || true
             _____     _
   _____   _|___ /  __| | _____   __
  / _ \ \ / / |_ \ / _` |/ _ \ \ / /
 |  __/\ V / ___) | (_| |  __/\ V /
  \___| \_/ |____/ \__,_|\___| \_/
EOF
logo="             ${logo#"${logo%%[![:space:]]*}"}"
text="Debian trixie on LEGO MINDSTORMS EV3!"

printf '%s\n\n%s\n\n' "$logo" "$text" > /etc/motd
# A backslash starts an escape sequence in these two files.
printf '%s\n\n%s\n\n' "${logo//\\/\\\\}" "$text" > /etc/issue.net
{ cat /etc/issue.net; printf '\\n \\l\n\n'; } > /etc/issue

# base-files owns this file. With the diversion, an upgrade keeps this one.
dpkg-divert --quiet --local --rename --add /usr/lib/os-release
cat > /usr/lib/os-release << 'EOF'
PRETTY_NAME="ev3dev-trixie"
NAME="ev3dev-trixie"
VERSION_ID="13"
VERSION_CODENAME=trixie
ID=ev3dev
ID_LIKE=debian
HOME_URL="https://www.ev3dev.org"
SUPPORT_URL="https://www.ev3dev.org/support"
BUG_REPORT_URL="https://github.com/ev3dev/ev3dev/issues"
EOF

# The device ID is the one of the LEGO firmware.
sed -i 's/^\[General\]$/&\nClass = 0x000100\nDeviceID = usb:0694:0005:0316/' /etc/bluetooth/main.conf

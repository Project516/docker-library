#!/bin/bash

set -e

# Debian's default password hash, yescrypt, needs about 16 MB for each login.
# On the EV3 two logins at once run out of memory. Use stretch's SHA-512.
sed -i '/pam_unix.so/s/yescrypt/sha512/' /etc/pam.d/common-password
sed -i 's/^ENCRYPT_METHOD .*/ENCRYPT_METHOD SHA512/' /etc/login.defs

# Add default user and give them sudo powers
adduser --disabled-password --gecos "" robot
echo "robot:maker" | chpasswd
grep -q '^robot:\$6\$' /etc/shadow

# ev3dev-adduser-config gives new users most groups. These are only for robot. The
# ev3 layer adds ev3dev, which ev3-systemd creates.
usermod -a -G sudo,adm,netdev robot

# automatically start console-runner on boot
systemctl enable console-runner@tty5.service

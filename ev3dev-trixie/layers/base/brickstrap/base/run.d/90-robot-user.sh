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

# The groups stretch's ev3dev-adduser-config gave new users. The ev3 layer
# adds ev3dev, which ev3-systemd creates.
for g in sudo adm dialout cdrom floppy tty audio video plugdev users input netdev \
        i2c bluetooth; do
    if getent group "$g" > /dev/null; then
        usermod -a -G "$g" robot
    fi
done

# automatically start console-runner on boot
systemctl enable console-runner@tty5.service

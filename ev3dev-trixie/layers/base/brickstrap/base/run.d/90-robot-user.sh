#!/bin/bash

set -e

# Add default user and give them sudo powers
adduser --disabled-password --gecos "" robot
echo "robot:maker" | chpasswd

# The groups stretch's ev3dev-adduser-config gave new users. The ev3 layer
# adds ev3dev, which ev3-systemd creates.
for g in sudo adm audio video plugdev users input netdev i2c bluetooth; do
    if getent group "$g" > /dev/null; then
        usermod -a -G "$g" robot
    fi
done

# automatically start console-runner on boot
systemctl enable console-runner@tty5.service

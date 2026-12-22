#!/bin/bash

set -e

# e2scrub checks LVM snapshots, which the EV3 does not use, and
# e2scrub_reap took over 4 minutes of a 64 MB, 300 MHz boot.
systemctl mask e2scrub_reap.service e2scrub_all.timer

# connman manages the network. ifupdown's networking.service has no
# interfaces to bring up but waits for udev to settle, which holds back
# network.target and brickman. ifup still works by hand.
systemctl disable networking.service

# Start sshd on the first connection instead of during boot.
systemctl disable ssh.service
systemctl enable ssh.socket

# connman saves and restores the rfkill state. On the EV3 systemd-rfkill also
# ran into its start timeout during boot.
systemctl mask systemd-rfkill.service systemd-rfkill.socket

#!/bin/bash

set -e

# e2scrub checks LVM snapshots, which the EV3 does not use, and
# e2scrub_reap took over 4 minutes of a 64 MB, 300 MHz boot.
systemctl mask e2scrub_reap.service e2scrub_all.timer

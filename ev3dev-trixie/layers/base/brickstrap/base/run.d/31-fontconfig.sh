#!/bin/bash

set -e

# Build the fontconfig cache. This takes a long time, so do it now rather
# than the first time an application uses fontconfig. Otherwise, there is a
# long delay starting brickman on the first boot.
#
# The cache stores the modification time of each font directory with its
# nanoseconds. The tar file of the image only keeps seconds, so round the times
# first, or the cache is out of date on the SD card.
now=$(date +%s)
for dir in /usr/share/fonts /usr/local/share/fonts; do
    if [ -d "$dir" ]; then
        find "$dir" -type d -exec touch -d "@$now" {} +
    fi
done
fc-cache -f

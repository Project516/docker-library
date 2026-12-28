#!/bin/bash

set -e

# Build the fontconfig cache. This takes a long time, so do it now rather
# than the first time an application uses fontconfig. Otherwise, there is a
# long delay starting brickman on the first boot.
#
# The cache stores the modification time of each font directory with its
# nanoseconds. The tar file of the image only keeps seconds, so drop the
# nanoseconds first, or the cache is out of date on the SD card. Leave the other
# directories alone: docker can lose a change of only the time, and then the
# cache of a later layer does not match.
for dir in /usr/share/fonts /usr/local/share/fonts; do
    if [ -d "$dir" ]; then
        find "$dir" -type d -printf '%T@ %p\n' |
        while read -r time path; do
            case ${time#*.} in
                *[1-9]*) touch -d "@${time%.*}" "$path" ;;
            esac
        done
    fi
done
fc-cache -f

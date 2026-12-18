#!/bin/bash

set -e

# The debian image also ships its sources in deb822 form. Keep one list.
rm -f /etc/apt/sources.list.d/debian.sources

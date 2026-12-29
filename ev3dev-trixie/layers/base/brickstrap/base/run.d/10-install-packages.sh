#!/bin/bash

set -e

export DEBIAN_FRONTEND=noninteractive
export DEBCONF_NONINTERACTIVE_SEEN=true

debconf-set-selections << EOF
locales         locales/locales_to_be_generated         multiselect     en_US.UTF-8 UTF-8
locales         locales/default_environment_locale      select          en_US.UTF-8
flash-kernel    flash-kernel/linux_cmdline              string
EOF


apt-get update --yes
apt-get install --yes --no-install-recommends \
    alsa-utils \
    avahi-daemon \
    bash-completion \
    beep \
    bind9-host \
    bluez \
    brickd \
    brickman \
    brickrun \
    bsdextrautils \
    ca-certificates \
    connman \
    console-setup \
    conspy \
    curl \
    dosfstools \
    e2fsprogs \
    espeak-ng \
    ethtool \
    ev3dev-adduser-config \
    ev3dev-archive-keyring \
    ev3dev-base-files \
    ev3dev-bluez-config \
    ev3dev-connman-config \
    ev3dev-tools \
    evtest \
    fake-hwclock \
    fbcat \
    fbset \
    fdisk \
    file \
    firmware-ath9k-htc \
    firmware-libertas \
    firmware-linux-free \
    firmware-mediatek \
    firmware-misc-nonfree \
    firmware-realtek \
    firmware-zd1211 \
    flash-kernel \
    fontconfig \
    i2c-tools \
    iproute2 \
    iptables \
    iputils-ping \
    keyutils \
    kmod \
    less \
    libnss-mdns \
    libnss-myhostname \
    libpam-systemd \
    linux-sysctl-defaults \
    locales \
    nano \
    ncal \
    net-tools \
    netbase \
    netcat-openbsd \
    netpbm \
    parted \
    procps \
    psmisc \
    python3 \
    python3-evdev \
    python3-pil \
    python3-serial \
    screen \
    ssh \
    sudo \
    systemd-sysv \
    tree \
    usb-modeswitch \
    usbutils \
    util-linux-extra \
    vim \
    vorbis-tools \
    wget \
    whiptail \
    wireless-regdb \
    wpasupplicant \
    xfonts-100dpi \
    xfonts-75dpi \
    xfonts-base \
    xfonts-efont-unicode \
    xfonts-efont-unicode-ib \
    xfonts-unifont \
    xxd

# The locales package ignores the default from above.
update-locale LANG=en_US.UTF-8

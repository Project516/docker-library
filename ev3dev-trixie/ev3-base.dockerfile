# Minimal base image for ev3dev on LEGO MINDSTORMS EV3 hardware
#
# repo/ must hold a flat apt repository of the ev3dev packages
# (Packages and Release with Origin "ev3dev"). It is only used during the build.

FROM --platform=linux/arm/v5 docker.io/library/debian:trixie
COPY layers/debian/ /
COPY repo/ /var/lib/ev3dev-local-repo/
COPY layers/base/ /
RUN chmod g-w,o-w /usr/local/bin /usr/local/sbin /usr/bin /usr/sbin /bin /sbin
RUN /brickstrap/base/run
COPY layers/ev3/ /
RUN /brickstrap/ev3/run

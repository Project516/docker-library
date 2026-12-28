# Minimal base image for ev3dev on LEGO MINDSTORMS EV3 hardware

FROM --platform=linux/arm/v5 docker.io/library/debian:trixie
# Git does not store group permissions, so they depend on the umask of the computer that builds
# the image. COPY would also give them to directories like / and /etc.
COPY --chmod=go-w layers/debian/ /
COPY --chmod=go-w layers/base/ /
RUN /brickstrap/base/run
COPY --chmod=go-w layers/ev3/ /
RUN /brickstrap/ev3/run

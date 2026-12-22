# Official ev3dev image for LEGO MINDSTORMS EV3 hardware

FROM --platform=linux/arm/v5 ev3dev/ev3dev-trixie-ev3-base
COPY repo/ /var/lib/ev3dev-local-repo/
COPY layers/generic/ /
RUN /brickstrap/generic/run
ARG BRICKSTRAP_IMAGE_NAME=unknown-ev3dev-trixie-ev3-generic
ENV BRICKSTRAP_IMAGE_NAME ${BRICKSTRAP_IMAGE_NAME}
RUN echo "$BRICKSTRAP_IMAGE_NAME" > /etc/ev3dev-release

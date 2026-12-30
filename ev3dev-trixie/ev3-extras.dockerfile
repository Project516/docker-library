# The generic image with the parts of ev3dev-stretch that it leaves out
#
# repo/ must hold a flat apt repository of the packages to add (Packages and
# Release with Origin "ev3dev"). It is only used during the build.

FROM --platform=linux/arm/v5 ev3dev/ev3dev-trixie-ev3-generic
COPY repo/ /var/lib/ev3dev-local-repo/
COPY --chmod=go-w layers/extras/ /
RUN /brickstrap/extras/run
# The ENV of the generic image would hide an ARG with the same name.
ARG IMAGE_NAME=unknown-ev3dev-trixie-ev3-extras
ENV BRICKSTRAP_IMAGE_NAME ${IMAGE_NAME}
RUN echo "$BRICKSTRAP_IMAGE_NAME" > /etc/ev3dev-release

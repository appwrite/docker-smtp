FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

LABEL maintainer="team@appwrite.io"

RUN \
    apk add --no-cache \
        exim && \
    rm -rf /var/cache/apk/*

COPY exim.conf /etc/exim/exim.conf

EXPOSE 25

CMD ["exim", "-bd", "-q15m", "-v"]

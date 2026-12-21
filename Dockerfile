FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

RUN apk add --no-cache aria2 busybox-extras

COPY www /www

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh /www/cgi-bin/delete

EXPOSE 8080 6800

ENTRYPOINT ["/entrypoint.sh"]
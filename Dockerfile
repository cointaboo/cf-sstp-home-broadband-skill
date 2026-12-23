FROM alpine:3.20
RUN apk add --no-cache ca-certificates curl tar gzip
COPY rootfs/ /
RUN set -e; \
    curl -fsSL -o /tmp/core.gz https://github.com/MetaCubeX/mihomo/releases/download/v1.19.35/mihomo-linux-amd64-v1.19.35.gz; \
    gzip -dc /tmp/core.gz > /usr/local/bin/core; \
    curl -fsSL -o /tmp/caddy.tgz https://github.com/caddyserver/caddy/releases/download/v2.8.4/caddy_2.8.4_linux_amd64.tar.gz; \
    tar -xzf /tmp/caddy.tgz -C /tmp caddy; mv /tmp/caddy /usr/local/bin/edge; \
    chmod +x /usr/local/bin/start.sh /usr/local/bin/core /usr/local/bin/edge /usr/local/bin/refresh; \
    rm -f /tmp/core.gz /tmp/caddy.tgz
EXPOSE 8080
CMD ["/bin/sh", "/usr/local/bin/start.sh"]

# syntax=docker/dockerfile:1.7
ARG ALPINE_VERSION=3.21
FROM alpine:${ALPINE_VERSION}

LABEL org.opencontainers.image.title="openvpn"
LABEL org.opencontainers.image.description="OpenVPN server image (Alpine-based) with easy-rsa and iptables"

SHELL ["/bin/ash", "-eo", "pipefail", "-c"]

RUN apk add --no-cache \
      bash \
      iptables \
      openvpn \
      openssl \
      easy-rsa \
    && mkdir -p /dev/net && mknod /dev/net/tun c 10 200 2>/dev/null && chmod 600 /dev/net/tun 2>/dev/null

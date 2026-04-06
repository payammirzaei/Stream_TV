# Custom nginx with nginx-rtmp-module (build script avoids Docker $$ parsing issues).
FROM nginx:1.25.3-bookworm

ARG ENABLED_MODULES=rtmp

COPY build-nginx-rtmp.sh /tmp/build-nginx-rtmp.sh

# Strip Windows CRLF so /bin/sh can execute the script on Linux.
RUN sed -i 's/\r$//' /tmp/build-nginx-rtmp.sh \
    && chmod +x /tmp/build-nginx-rtmp.sh \
    && if [ "$ENABLED_MODULES" != "rtmp" ]; then echo "Only ENABLED_MODULES=rtmp is supported"; exit 1; fi \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        wget \
        libpcre3-dev \
        zlib1g-dev \
        libssl-dev \
    && /tmp/build-nginx-rtmp.sh \
    && apt-get purge -y build-essential wget \
    && apt-get autoremove -y \
    && rm -rf /var/lib/apt/lists/* \
    && rm -f /tmp/build-nginx-rtmp.sh \
    && mkdir -p /tmp/hls \
    && chown nginx:nginx /tmp/hls \
    && rm -f /etc/nginx/conf.d/default.conf /etc/nginx/templates/default.conf.template

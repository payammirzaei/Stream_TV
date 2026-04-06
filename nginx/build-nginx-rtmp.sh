#!/bin/sh
set -eux

VER=$(nginx -v 2>&1 | sed 's/.*nginx\///;s/ .*//')
cd /tmp
wget -q "http://nginx.org/download/nginx-${VER}.tar.gz"
wget -q "https://github.com/arut/nginx-rtmp-module/archive/v1.2.2.tar.gz"
tar zxf "nginx-${VER}.tar.gz"
tar zxf v1.2.2.tar.gz
cd "nginx-${VER}"

# Command substitution word-splits cc-opt; eval preserves Debian's quoted flags.
eval "./configure $(nginx -V 2>&1 | sed -n -e 's/^configure arguments: //p') --add-module=/tmp/nginx-rtmp-module-1.2.2"

make -j"$(nproc)"
make install

cd /tmp
rm -rf "/tmp/nginx-${VER}" "/tmp/nginx-${VER}.tar.gz" /tmp/v1.2.2.tar.gz /tmp/nginx-rtmp-module-1.2.2

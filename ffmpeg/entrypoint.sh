#!/bin/sh
set -e
# Set in .env or docker-compose, e.g. INPUT_MEDIA=/media/video.mp4 (must exist under ./media on the host).
INPUT="${INPUT_MEDIA:-/media/test.mp4}"
exec ffmpeg -re -stream_loop -1 -i "$INPUT" \
  -c:v libx264 -preset veryfast -tune zerolatency \
  -c:a aac -ar 44100 -f flv \
  "${RTMP_URL}"

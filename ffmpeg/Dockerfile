FROM ubuntu:24.04

RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /entrypoint.sh
RUN sed -i 's/\r$//' /entrypoint.sh && chmod +x /entrypoint.sh

# RTMP_URL from docker-compose; use a script so sh does not treat $$ as PID (was "1RTMP_URL").
ENTRYPOINT ["/entrypoint.sh"]

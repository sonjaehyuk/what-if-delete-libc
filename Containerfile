FROM debian:12-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 openjdk-17-jre-headless \
    binutils \
 && rm -rf /var/lib/apt/lists/*

COPY demo.sh /demo.sh
RUN chmod +x /demo.sh

CMD ["/demo.sh"]


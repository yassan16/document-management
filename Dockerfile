FROM ubuntu:26.04

RUN apt-get update \
    && apt-get install -y --no-install-recommends golang-go nano python3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
CMD ["bash"]

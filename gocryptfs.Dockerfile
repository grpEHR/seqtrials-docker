FROM ubuntu:24.04

RUN apt-get update && apt-get install -y gocryptfs fuse3 && \
    rm -rf /var/lib/apt/lists/*

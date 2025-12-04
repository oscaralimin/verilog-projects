FROM ubuntu:22.04

# Avoid interactive tzdata prompts
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    ca-certificates \
    iverilog \
    verilator \
    python3 \
    python3-pip \
    make \
    && rm -rf /var/lib/apt/lists/*

# Optional: create a workspace directory
WORKDIR /workspace

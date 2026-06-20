FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    gcc-arm-none-eabi \
    gdb-multiarch \
    git \
    python3 \
    openocd \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*  



WORKDIR /workspaces/TexasInstrumentsArduPilot
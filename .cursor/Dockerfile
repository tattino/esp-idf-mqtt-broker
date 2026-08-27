# Development image for the esp-idf-mqtt-broker firmware.
#
# The official Espressif image ships a ready-to-use ESP-IDF v4.4 framework:
# the xtensa-esp32-elf cross toolchain, esptool, and a matching Python
# virtual environment. v4.4 is required because this project uses APIs that
# were removed in ESP-IDF v5.0 (the tcpip_adapter_* compatibility layer,
# ip4addr_ntoa(), and the legacy register_component()/COMPONENT_SRCS CMake).
FROM espressif/idf:release-v4.4

# Runtime libraries needed by the Espressif ESP32 QEMU build, so the compiled
# firmware can be booted headlessly for smoke testing (see .cursor/install.sh).
USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends libslirp0 libpixman-1-0 xz-utils \
    && rm -rf /var/lib/apt/lists/*

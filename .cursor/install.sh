#!/usr/bin/env bash
#
# Repository bootstrap for the esp-idf-mqtt-broker project.
# Idempotent: safe to re-run against a cached/partially prepared checkout.
set -euo pipefail

cd "$(dirname "$0")/.."

# The official espressif/idf image sets IDF_PATH and provides export.sh, which
# puts idf.py and the xtensa toolchain on PATH.
# shellcheck disable=SC1091
. "${IDF_PATH:-/opt/esp/idf}/export.sh"

# Mongoose networking library. Pinned to 7.2 on purpose: this project (last
# updated April 2021) is written against the 7.2 MQTT API and does NOT compile
# against newer releases. Concretely it relies on:
#   - mg_mqtt_pub(c, &topic, &data)      3-arg form (5-arg since 7.3)
#   - mg_mqtt_sub(c, &topic)             2-arg form (3-arg since 7.3)
#   - mg_log_set("1")                    string spec (int level since 7.7)
#   - single-file amalgamation with no separate mongoose_config.h
if [ ! -d components/mongoose/.git ]; then
  git clone --depth 1 --branch 7.2 \
    https://github.com/cesanta/mongoose.git components/mongoose
fi

# Register Mongoose as an ESP-IDF component (the upstream repo does not ship an
# ESP-IDF component CMakeLists.txt).
echo 'idf_component_register(SRCS "mongoose.c" INCLUDE_DIRS ".")' \
  > components/mongoose/CMakeLists.txt

# Configure for ESP32 and build the firmware.
idf.py set-target esp32
idf.py build

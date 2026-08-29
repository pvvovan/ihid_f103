#!/usr/bin/env bash

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
PRESET_NAME=Release

cmake -S "${SCRIPT_DIR}" --preset=${PRESET_NAME} -D OS_ARCH_VARIANT=cortex_m3
cmake --build "${SCRIPT_DIR}/build/${PRESET_NAME}"

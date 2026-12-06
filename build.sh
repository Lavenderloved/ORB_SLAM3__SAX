#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

BUILD_TYPE="${BUILD_TYPE:-Release}"
BUILD_DIR="${BUILD_DIR:-${ROOT_DIR}/build/${BUILD_TYPE}}"
JOBS="${JOBS:-4}"

# Configure
cmake -S "${ROOT_DIR}" \
      -B "${BUILD_DIR}" \
      -DCMAKE_BUILD_TYPE="${BUILD_TYPE}" \
      "$@"

# Build
cmake --build "${BUILD_DIR}" \
      --config "${BUILD_TYPE}" \
      --parallel "${JOBS}"

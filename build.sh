#!/usr/bin/env bash
set -euo pipefail

BUILD_DIR="${BUILD_DIR:-build-cmake}"
BUILD_TYPE="${BUILD_TYPE:-Release}"

if ! command -v cmake >/dev/null 2>&1; then
  echo "cmake not found. Install it first (e.g., 'sudo dnf install cmake')." >&2
  exit 1
fi

cmake -S . -B "${BUILD_DIR}" -DCMAKE_BUILD_TYPE="${BUILD_TYPE}"
cmake --build "${BUILD_DIR}"

echo "Build complete."
echo "Run from bin/ to pick up data files:"
echo "  cd bin && ../${BUILD_DIR}/bin/allmap-editor"
